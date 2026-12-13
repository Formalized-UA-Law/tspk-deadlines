#!/usr/bin/env python3
"""Extract Civil Procedure Code deadlines that are already numbers.

The kernel is three spans that are not converted into each other: an hour,
a day, and a full day (``доба``). ``не пізніше N`` keeps only the high end.
``не менше N`` and ``не пізніше ніж за N`` keep only the low end: the second
is notice given at least N before the event. ``протягом N`` and ``через N``
state the period itself, so both ends are that number. A month or a year is
recorded beside the kernel and is not turned into days.

``негайно``, ``найкоротший строк`` and ``розумний строк`` stay out of Lean.
``до 24 години`` and ``пізніше 17 години`` are clocks, not durations. Text
after ``### Розділ XII ПРИКІНЦЕВІ ПОЛОЖЕННЯ`` is not attributed to the last
article. ``той самий строк`` copies a duration only on the same line.
"""

from __future__ import annotations

import hashlib
import json
import math
import re
import subprocess
import sys
from collections import defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
DEFAULT_CORPUS = ROOT.parent / "source-of-truth"
DEFAULT_SKELETON = ROOT.parent / "skeleton"

CORPUS_COMMIT = "736055ecb1cecf8a1a739a04ae59545ebcbd44fd"
SKELETON_COMMIT = "5e4ee771264b0e8c4acf450f485b7f266fd13a65"
SOURCE_SHA256 = "40d86198268359534651c4aa3bcf03853908e20376de1d2e22cff58da6c3c15a"
NREG = "1618-15"
EDITION_DATE = "2026-11-25"
EXPECTED_ARTICLES = 525
FINAL_LINE = 13169

HEADING_RE = re.compile(r"^###### Стаття\s+(\d+(?:\s*-\s*\d+)*)\.?\s*(.*)$")
SECTION_RE = re.compile(r"^#{1,5}\s+\S")
PART_RE = re.compile(r"^(\d+)\\\.(?:\s|$)")
LINK_RE = re.compile(r"\[([^\]]*)\]\([^)]*\)")

UNITS = {
    "одного": 1, "однієї": 1, "один": 1, "одна": 1, "одне": 1, "одну": 1,
    "двох": 2, "два": 2, "дві": 2,
    "трьох": 3, "три": 3,
    "чотирьох": 4, "чотири": 4,
    "п'яти": 5, "п'ять": 5,
    "шести": 6, "шість": 6,
    "семи": 7, "сім": 7,
    "восьми": 8, "вісім": 8,
    "дев'яти": 9, "дев'ять": 9,
}
TEENS = {
    "одинадцяти": 11, "одинадцять": 11,
    "дванадцяти": 12, "дванадцять": 12,
    "тринадцяти": 13, "тринадцять": 13,
    "чотирнадцяти": 14, "чотирнадцять": 14,
    "п'ятнадцяти": 15, "п'ятнадцять": 15,
    "шістнадцяти": 16, "шістнадцять": 16,
    "сімнадцяти": 17, "сімнадцять": 17,
    "вісімнадцяти": 18, "вісімнадцять": 18,
    "дев'ятнадцяти": 19, "дев'ятнадцять": 19,
}
TENS = {
    "десяти": 10, "десять": 10,
    "двадцяти": 20, "двадцять": 20,
    "тридцяти": 30, "тридцять": 30,
    "сорока": 40, "сорок": 40,
    "п'ятдесяти": 50, "п'ятидесяти": 50, "п'ятдесят": 50,
    "шістдесяти": 60, "шістдесят": 60,
    "сімдесяти": 70, "сімдесят": 70,
    "вісімдесяти": 80, "вісімдесят": 80,
    "дев'яноста": 90, "дев'яносто": 90,
}
HUNDREDS = {
    "ста": 100, "сто": 100,
    "двохсот": 200, "двісті": 200,
    "трьохсот": 300, "триста": 300,
    "чотирьохсот": 400, "чотириста": 400,
    "п'ятисот": 500, "п'ятсот": 500,
    "шестисот": 600, "шістсот": 600,
    "семисот": 700, "сімсот": 700,
    "восьмисот": 800, "вісімсот": 800,
    "дев'ятисот": 900, "дев'ятсот": 900,
}
THOUSANDS = {"тисячі", "тисяч", "тисяча", "тисячу"}
MILLIONS = {"мільйон", "мільйона", "мільйону", "мільйони", "мільйонів", "мільйоном"}
HOUR_WORDS = {"година", "години", "годин", "годину"}
DAY_WORDS = {"день", "дні", "днів", "дня"}
FULL_WORDS = {"доба", "доби", "діб", "добу", "добі"}
MONTH_WORDS = {"місяць", "місяці", "місяців", "місяця"}
YEAR_WORDS = {"рік", "роки", "років", "року"}
KERNEL_SPANS = {"hour", "day", "fullDay"}
LONGER_SPANS = {"month", "year"}
AGE_WORDS = {"віці", "віком", "віку", "вік", "досягнення"}
MAX_WORDS = 8

# Longest phrase first. ``ніж за`` is notice in advance, so the bound is a floor.
INTRODUCERS = [
    (["не", "пізніше", "ніж", "протягом"], "maximum"),
    (["не", "пізніш", "ніж", "протягом"], "maximum"),
    (["не", "пізніше", "як", "протягом"], "maximum"),
    (["не", "пізніш", "як", "протягом"], "maximum"),
    (["не", "пізніше", "ніж", "через"], "maximum"),
    (["не", "пізніш", "ніж", "через"], "maximum"),
    (["не", "пізніше", "як", "через"], "maximum"),
    (["не", "пізніш", "як", "через"], "maximum"),
    (["не", "пізніше", "ніж", "за"], "minimum"),
    (["не", "пізніш", "ніж", "за"], "minimum"),
    (["не", "пізніше", "як", "за"], "minimum"),
    (["не", "пізніш", "як", "за"], "minimum"),
    (["не", "пізніше", "ніж"], "maximum"),
    (["не", "пізніш", "ніж"], "maximum"),
    (["не", "пізніше", "як"], "maximum"),
    (["не", "пізніш", "як"], "maximum"),
    (["не", "пізніше"], "maximum"),
    (["не", "пізніш"], "maximum"),
    # ``як через`` / ``ніж через`` is a wait, so the bound is a floor. The short
    # form ``раніш`` is the same word as ``раніше``.
    (["не", "раніше", "ніж", "через"], "minimum"),
    (["не", "раніш", "ніж", "через"], "minimum"),
    (["не", "раніше", "як", "через"], "minimum"),
    (["не", "раніш", "як", "через"], "minimum"),
    (["не", "раніше", "ніж", "за"], "minimum"),
    (["не", "раніш", "ніж", "за"], "minimum"),
    (["не", "раніше", "ніж"], "minimum"),
    (["не", "раніш", "ніж"], "minimum"),
    (["не", "раніше"], "minimum"),
    (["не", "раніш"], "minimum"),
    (["не", "менше", "ніж"], "minimum"),
    (["не", "менше"], "minimum"),
    (["не", "більше", "ніж"], "maximum"),
    (["не", "більше"], "maximum"),
    # Short form of ``більше``, same as ``пізніш`` next to ``пізніше``.
    (["не", "більш", "ніж"], "maximum"),
    (["не", "більш", "як"], "maximum"),
    (["не", "більш"], "maximum"),
    (["щонайменше"], "minimum"),
    (["щонайбільше"], "maximum"),
    # Accusative ``на строк до`` is the same cap as instrumental ``строком до``.
    (["на", "строк", "до"], "maximum"),
    (["строком", "до"], "maximum"),
    (["строком", "на"], "fixed"),
    (["протягом"], "fixed"),
    (["через"], "fixed"),
]


class ParseError(ValueError):
    pass


def parse_key(raw: str) -> tuple[int, ...]:
    parts = tuple(int(piece) for piece in re.split(r"\s*-\s*", raw) if piece)
    if not parts or len(parts) > 3 or any(part <= 0 for part in parts):
        raise ParseError(f"article key: {raw}")
    return parts


def code_of(key: tuple[int, ...]) -> int:
    a = key[0]
    b = key[1] if len(key) > 1 else 0
    c = key[2] if len(key) > 2 else 0
    if b >= 100 or c >= 100:
        raise ParseError(f"article key does not fit the code: {key}")
    return a * 10000 + b * 100 + c


def article_label(key: tuple[int, ...]) -> str:
    return "-".join(str(part) for part in key)


def soften(line: str) -> str:
    text = (
        line.replace("\u2019", "'")
        .replace("\u2018", "'")
        .replace("\u02bc", "'")
        .replace("`", "'")
    )
    text = LINK_RE.sub(r"\1", text)
    text = re.sub(r"<[^>]+>", " ", text)
    text = text.replace("\\", "")
    text = text.replace("%", "pct")
    text = text.lower()
    text = re.sub(r"[^0-9a-zа-яіїєґ',\s]", " ", text)
    text = re.sub(r"(?<!\d),|,(?!\d)", " ", text)
    return re.sub(r"\s+", " ", text).strip()


def reduced(num: int, den: int) -> tuple[int, int]:
    if den <= 0 or num <= 0:
        return (0, 0)
    divisor = math.gcd(num, den)
    return (num // divisor, den // divisor)


def parse_small(tokens: list[str]) -> int | None:
    if not tokens:
        return 0
    total = 0
    if tokens[0] in HUNDREDS:
        total += HUNDREDS[tokens[0]]
        tokens = tokens[1:]
    if not tokens:
        return total
    if len(tokens) > 2:
        return None
    if len(tokens) == 1:
        word = tokens[0]
        for table in (TEENS, TENS, UNITS):
            if word in table:
                return total + table[word]
        return None
    if tokens[0] in TENS and tokens[1] in UNITS:
        return total + TENS[tokens[0]] + UNITS[tokens[1]]
    return None


def parse_integer(tokens: list[str]) -> int | None:
    millions = [index for index, token in enumerate(tokens) if token in MILLIONS]
    if len(millions) > 1:
        return None
    if len(millions) == 1:
        index = millions[0]
        head, tail = tokens[:index], tokens[index + 1 :]
        multiplier = parse_small(head) if head else 1
        if multiplier is None or multiplier <= 0:
            return None
        rest = parse_integer(tail) if tail else 0
        if rest is None:
            return None
        return multiplier * 1_000_000 + rest
    thousands = [index for index, token in enumerate(tokens) if token in THOUSANDS]
    if len(thousands) > 1:
        return None
    if len(thousands) == 1:
        index = thousands[0]
        head, tail = tokens[:index], tokens[index + 1 :]
        multiplier = parse_small(head) if head else 1
        if multiplier is None or multiplier <= 0:
            return None
        rest = parse_small(tail) if tail else 0
        if rest is None:
            return None
        return multiplier * 1000 + rest
    if not tokens:
        return None
    return parse_small(tokens)


def parse_number(tokens: list[str]) -> tuple[int, int] | None:
    if not tokens:
        return None
    if tokens[0] in {"півтори", "півтора"}:
        if len(tokens) == 1:
            return (3, 2)
        if len(tokens) == 2 and tokens[1] in THOUSANDS:
            return (1500, 1)
        return None
    if len(tokens) == 1:
        decimal = re.fullmatch(r"(\d+),(\d+)", tokens[0])
        if decimal:
            whole, fraction = decimal.group(1), decimal.group(2)
            den = 10 ** len(fraction)
            num = int(whole) * den + int(fraction)
            frac = reduced(num, den)
            return frac if frac[0] > 0 else None
        if re.fullmatch(r"\d+", tokens[0]):
            value = int(tokens[0])
            return (value, 1) if value > 0 else None
    if any(re.search(r"\d", token) for token in tokens):
        return None
    value = parse_integer(tokens)
    if value is None or value <= 0:
        return None
    return (value, 1)


def is_stop(token: str) -> bool:
    return (
        token in HOUR_WORDS | DAY_WORDS | FULL_WORDS | MONTH_WORDS | YEAR_WORDS
        or token.startswith("робоч")
        or token.startswith("календар")
        or token in {"до", "від", "на", "строк", "або", "і", "ніж", "як", "за", "чи", "але", "через", "протягом"}
    )


def read_number(tokens: list[str], start: int) -> tuple[tuple[int, int], int, str] | None:
    best: tuple[tuple[int, int], int, str] | None = None
    limit = min(MAX_WORDS, len(tokens) - start)
    for length in range(1, limit + 1):
        chunk = tokens[start : start + length]
        if any(is_stop(token) for token in chunk):
            break
        frac = parse_number(chunk)
        if frac is not None:
            best = (frac, start + length, " ".join(chunk))
    return best


def span_of(token: str) -> str | None:
    if token in HOUR_WORDS:
        return "hour"
    if token in DAY_WORDS:
        return "day"
    if token in FULL_WORDS:
        return "fullDay"
    if token in MONTH_WORDS:
        return "month"
    if token in YEAR_WORDS:
        return "year"
    return None


def read_span(tokens: list[str], index: int) -> tuple[str | None, int]:
    if index >= len(tokens):
        return None, index
    token = tokens[index]
    span = span_of(token)
    if span is not None:
        return span, index + 1
    if token.startswith(("годин", "діб", "доб", "дні", "днів", "місяц", "рокі", "років", "року")):
        raise ParseError(f"unknown time spelling: {token}")
    return None, index


def skip_qual(tokens: list[str], index: int) -> tuple[int, str]:
    if index < len(tokens) and tokens[index].startswith("робоч"):
        return index + 1, "working"
    if index < len(tokens) and tokens[index].startswith("календар"):
        return index + 1, "calendar"
    return index, "plain"


def read_next_day(tokens: list[str], index: int) -> tuple[tuple[int, int], int, str, str, str] | None:
    window = tokens[index : index + 4]
    if window[:3] in (
        ["наступного", "робочого", "дня"],
        ["наступний", "робочий", "день"],
        ["наступному", "робочому", "дні"],
    ):
        return (1, 1), index + 3, " ".join(window[:3]), "working", "day"
    if window[:2] in (
        ["наступного", "дня"],
        ["наступний", "день"],
        ["наступному", "дні"],
    ):
        return (1, 1), index + 2, " ".join(window[:2]), "plain", "day"
    if window == ["дня", "наступного", "за", "днем"]:
        return (1, 1), index + 4, "дня наступного за днем", "plain", "day"
    return None


def aged(tokens: list[str], index: int) -> bool:
    window = tokens[max(0, index - 4) : index]
    return any(token in AGE_WORDS or token.startswith("вік") for token in window)


def read_amount(tokens: list[str], index: int) -> tuple[tuple[int, int], int, str, str, str] | None:
    special = read_next_day(tokens, index)
    if special is not None:
        return special
    if aged(tokens, index):
        return None
    found = read_number(tokens, index)
    if found is None:
        return None
    frac, end, phrase = found
    end, qual = skip_qual(tokens, end)
    span, end = read_span(tokens, end)
    if span is None:
        return None
    return frac, end, phrase, qual, span


def match_introducer(tokens: list[str], index: int) -> tuple[str, int] | None:
    for phrase, kind in INTRODUCERS:
        if tokens[index : index + len(phrase)] == phrase:
            return kind, index + len(phrase)
    return None


def try_range(tokens: list[str], index: int) -> dict | None:
    if tokens[index] != "від":
        return None
    low = read_amount(tokens, index + 1)
    if low is None:
        return None
    low_frac, cursor, low_phrase, low_qual, low_span = low
    if cursor >= len(tokens) or tokens[cursor] != "до":
        return None
    high = read_amount(tokens, cursor + 1)
    if high is None:
        return None
    high_frac, end, high_phrase, high_qual, high_span = high
    if low_span is None or high_span is None:
        return None
    return {
        "kind": "range" if low_span == high_span and low_qual == high_qual else "mixed",
        "low": low_frac,
        "high": high_frac,
        "lowPhrase": low_phrase,
        "highPhrase": high_phrase,
        "span": low_span if low_span == high_span else "mixed",
        "highSpan": high_span,
        "dayKind": low_qual if low_qual == high_qual else "mixed",
        "end": end,
    }


def one_sided(kind: str, frac: tuple[int, int], phrase: str, qual: str, span: str, end: int) -> dict:
    record = {
        "kind": kind,
        "span": span,
        "dayKind": qual,
        "phrase": phrase,
        "end": end,
    }
    if kind == "maximum":
        record["high"] = frac
    elif kind == "minimum":
        record["low"] = frac
    elif kind == "fixed":
        record["low"] = frac
        record["high"] = frac
    else:
        raise ParseError(f"kind {kind}")
    return record


def punishment_citation(tokens: list[str], index: int) -> bool:
    """A Criminal Code sentence length cited inside the CPC is not a procedural term."""
    before = tokens[max(0, index - 12) : index]
    if any(token.startswith("невідбут") for token in before[-8:]):
        return True
    if not any(token.startswith(("позбавлен", "покаранн")) for token in before):
        return False
    near = before[-8:] + tokens[index : index + 3]
    return "строк" in near


def durations_in(tokens: list[str]) -> list[tuple[int, dict]]:
    found = []
    index = 0
    while index < len(tokens):
        ranged = try_range(tokens, index)
        if ranged is not None and ranged["span"] != "mixed":
            if not punishment_citation(tokens, index):
                found.append((index, ranged))
                index = ranged["end"]
                continue
        if ranged is not None and ranged["span"] == "mixed":
            raise ParseError(f"mixed range: {ranged['lowPhrase']} {ranged['span']} / {ranged['highSpan']}")
        matched = match_introducer(tokens, index)
        if matched is None:
            index += 1
            continue
        kind, cursor = matched
        # ``втрачає чинність через N`` is when a provision dies, not a CPC term.
        if tokens[index] == "через" and index > 0 and tokens[index - 1] in {"чинність", "чинності"}:
            index += 1
            continue
        if punishment_citation(tokens, index):
            index += 1
            continue
        amount = read_amount(tokens, cursor)
        # ``не більше ніж на 24 години``: ``на`` is the preposition in front of the length.
        if amount is None and cursor < len(tokens) and tokens[cursor] == "на":
            amount = read_amount(tokens, cursor + 1)
        if amount is None:
            index += 1
            continue
        frac, end, phrase, qual, span = amount
        found.append((index, one_sided(kind, frac, phrase, qual, span, end)))
        index = end
    return found


def same_term_at(tokens: list[str]) -> list[int]:
    found = []
    for index in range(len(tokens) - 2):
        if tokens[index] == "той" and tokens[index + 1] in {"самий", "же"} and tokens[index + 2] == "строк":
            found.append(index)
    return found


def unspecified_in(tokens: list[str]) -> list[tuple[int, str, int]]:
    found = []
    index = 0
    while index < len(tokens):
        token = tokens[index]
        if token == "негайно":
            found.append((index, "immediate", index + 1))
            index += 1
            continue
        if token.startswith("найкоротш") and index + 1 < len(tokens) and tokens[index + 1].startswith("строк"):
            found.append((index, "shortest", index + 2))
            index += 2
            continue
        if token.startswith("розумн") and "сумнів" not in token:
            window = tokens[index : index + 4]
            if any("сумнів" in item for item in window):
                index += 1
                continue
            for cursor, item in enumerate(window):
                if item.startswith("строк"):
                    found.append((index, "reasonable", index + cursor + 1))
                    index = index + cursor + 1
                    break
            else:
                index += 1
            continue
        index += 1
    return found


def base_record(article: dict, line_no: int, pos: int) -> dict:
    return {
        "article": article["article"],
        "key": list(article["key"]),
        "code": article["code"],
        "headingOrdinal": article["headingOrdinal"],
        "part": article["part"],
        "line": line_no,
        "role": "deadline",
        "excluded": article["excluded"],
        "pos": pos,
        "sameTerm": False,
    }


def attach_duration(article: dict, line_no: int, pos: int, amount: dict) -> dict:
    record = base_record(article, line_no, pos)
    record["kind"] = amount["kind"]
    record["span"] = amount["span"]
    record["dayKind"] = amount["dayKind"]
    record["list"] = "deadline" if amount["span"] in KERNEL_SPANS else "longer"
    if amount["span"] not in KERNEL_SPANS | LONGER_SPANS:
        raise ParseError(f"span {amount['span']}")
    if "low" in amount:
        record["low"] = amount["low"]
        record["lowPhrase"] = amount.get("lowPhrase", amount.get("phrase"))
    if "high" in amount:
        record["high"] = amount["high"]
        record["highPhrase"] = amount.get("highPhrase", amount.get("phrase"))
    return record


def snapshot(record: dict) -> dict:
    shot = {"kind": record["kind"], "span": record["span"], "dayKind": record["dayKind"]}
    if "low" in record:
        shot["low"] = record["low"]
    if "high" in record:
        shot["high"] = record["high"]
    return shot


def resolve_same(records: list[dict]) -> list[dict]:
    records = sorted(records, key=lambda item: item["pos"])
    resolved = []
    last = None
    for record in records:
        if record["kind"] != "same":
            resolved.append(record)
            last = record
            continue
        if last is None:
            # The antecedent is on another line. Keep the phrase, do not invent a number.
            record["list"] = "unresolved"
            resolved.append(record)
            continue
        copied = {
            key: value
            for key, value in last.items()
            if key not in {"sameTerm", "antecedent"}
        }
        copied["pos"] = record["pos"]
        copied["sameTerm"] = True
        copied["antecedent"] = snapshot(last)
        resolved.append(copied)
        last = copied
    return resolved


def parse_line(tokens: list[str], article: dict, line_no: int) -> list[dict]:
    records = []
    for pos, amount in durations_in(tokens):
        records.append(attach_duration(article, line_no, pos, amount))
    for pos in same_term_at(tokens):
        placeholder = base_record(article, line_no, pos)
        placeholder["kind"] = "same"
        placeholder["list"] = "deadline"
        records.append(placeholder)
    records = resolve_same(records)
    for pos, kind, _end in unspecified_in(tokens):
        record = base_record(article, line_no, pos)
        record["list"] = "unspecified"
        record["kind"] = kind
        records.append(record)
    return records


def walk(lines: list[str]) -> dict:
    buckets = {name: [] for name in ("deadline", "longer", "unspecified", "unresolved")}
    article: dict | None = None
    seen: dict[tuple[int, ...], int] = defaultdict(int)
    headings = 0
    struck = False
    for line_no, line in enumerate(lines, 1):
        # ``/\* ... \*/`` is text the Rada edition prints as struck through.
        opening = "/\\*" in line
        closing = "\\*/" in line
        if line.lstrip().startswith(">"):
            if closing:
                struck = False
            continue
        heading = HEADING_RE.match(line)
        if heading:
            key = parse_key(heading.group(1))
            headings += 1
            seen[key] += 1
            article = {
                "article": article_label(key),
                "key": key,
                "code": code_of(key),
                "headingOrdinal": seen[key],
                "part": None,
                "excluded": "виключено" in heading.group(2).lower(),
            }
            struck = (struck or opening) and not closing
            continue
        if SECTION_RE.match(line):
            article = None
            struck = (struck or opening) and not closing
            continue
        inside = struck or opening
        struck = (struck or opening) and not closing
        if inside or article is None:
            continue
        part = PART_RE.match(line)
        if part:
            article["part"] = int(part.group(1))
        soft = soften(line)
        if not soft:
            continue
        try:
            parsed = parse_line(soft.split(), article, line_no)
        except ParseError as exc:
            raise ParseError(f"line {line_no} article {article['article']}: {exc}") from exc
        for record in parsed:
            buckets[record["list"]].append(record)
    if headings != EXPECTED_ARTICLES:
        raise ParseError(f"heading count {headings} != {EXPECTED_ARTICLES}")
    assign_indexes(buckets)
    return {"buckets": buckets, "headings": headings}


def assign_indexes(buckets: dict[str, list[dict]]) -> None:
    grouped: dict[tuple[str, int, int], list[dict]] = defaultdict(list)
    for name, records in buckets.items():
        for record in records:
            grouped[(name, record["code"], record["headingOrdinal"])].append(record)
    for records in grouped.values():
        records.sort(key=lambda item: (item["line"], item["pos"]))
        for index, record in enumerate(records, 1):
            record["index"] = index


def git_head(path: Path) -> str:
    result = subprocess.run(
        ["git", "-C", str(path), "rev-parse", "HEAD"],
        check=True,
        capture_output=True,
        text=True,
    )
    return result.stdout.strip()


def sha256(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def skeleton_groups(skeleton: Path) -> dict[int, list[dict]]:
    data = json.loads((skeleton / "data" / "skeleton.json").read_text(encoding="utf-8"))
    act = next(item for item in data["acts"] if item["slug"] == NREG)
    if act["lean"] != "civilProcedure":
        raise ParseError("skeleton lean name changed")
    if len(act["articles"]) != EXPECTED_ARTICLES:
        raise ParseError("skeleton article count changed")
    groups: dict[int, list[dict]] = defaultdict(list)
    for article in act["articles"]:
        groups[article["code"]].append(article)
    return groups


def check_against_skeleton(records: list[dict], groups: dict[int, list[dict]]) -> None:
    for record in records:
        group = groups.get(record["code"])
        if not group:
            raise ParseError(f"line {record['line']}: code {record['code']} is not a civil-procedure article")
        ordinal = record["headingOrdinal"]
        if ordinal < 1 or ordinal > len(group):
            raise ParseError(f"line {record['line']}: heading ordinal {ordinal} for {record['code']}")
        article = group[ordinal - 1]
        if article["key"] != record["key"] or article["excluded"] != record["excluded"]:
            raise ParseError(f"line {record['line']}: article {record['article']} does not match the skeleton")


def term_dict(frac: tuple[int, int], span: str, day_kind: str) -> dict:
    num, den = frac
    if den <= 0 or num <= 0 or math.gcd(num, den) != 1:
        raise ParseError(f"fraction is not a positive reduced rational: {frac}")
    return {"num": num, "den": den, "span": span, "dayKind": day_kind}


def export_record(record: dict) -> dict:
    out = {
        "article": record["article"],
        "key": record["key"],
        "code": record["code"],
        "headingOrdinal": record["headingOrdinal"],
        "part": record["part"],
        "index": record["index"],
        "line": record["line"],
        "kind": record["kind"],
        "role": record["role"],
        "excluded": record["excluded"],
    }
    if record["list"] in {"unspecified", "unresolved"}:
        return out
    out["span"] = record["span"]
    out["dayKind"] = record["dayKind"]
    if record.get("sameTerm"):
        out["sameTerm"] = True
        out["antecedent"] = export_antecedent(record["antecedent"])
    if "low" in record:
        out["low"] = term_dict(record["low"], record["span"], record["dayKind"])
        if record.get("lowPhrase"):
            out["lowPhrase"] = record["lowPhrase"]
    if "high" in record:
        out["high"] = term_dict(record["high"], record["span"], record["dayKind"])
        if record.get("highPhrase"):
            out["highPhrase"] = record["highPhrase"]
    return out


def export_antecedent(shot: dict) -> dict:
    out = {"kind": shot["kind"], "span": shot["span"], "dayKind": shot["dayKind"]}
    if "low" in shot:
        out["low"] = {"num": shot["low"][0], "den": shot["low"][1]}
    if "high" in shot:
        out["high"] = {"num": shot["high"][0], "den": shot["high"][1]}
    return out


def exported(buckets: dict[str, list[dict]]) -> dict[str, list[dict]]:
    return {name: [export_record(record) for record in records] for name, records in buckets.items()}


def by_line(records: list[dict], line_no: int) -> list[dict]:
    return [record for record in records if record["line"] == line_no]


def expect(records: list[dict], line_no: int, article: str, expected: list[tuple]) -> None:
    found = [record for record in by_line(records, line_no) if record["kind"] != "same"]
    if len(found) != len(expected):
        raise ParseError(
            f"line {line_no}: {len(found)} records "
            f"{[(item['article'], item['kind'], item.get('span'), item.get('low'), item.get('high')) for item in found]}"
        )
    for record, (kind, low, high, span) in zip(found, expected):
        if record["article"] != article or record["kind"] != kind or record["span"] != span:
            raise ParseError(f"line {line_no}: {record['article']} {record['kind']} {record['span']}")
        if kind in {"range", "fixed"}:
            got = (record["low"]["num"], record["low"]["den"], record["high"]["num"], record["high"]["den"])
            if got != (*low, *high):
                raise ParseError(f"line {line_no}: {got}")
        elif kind == "maximum":
            got = (record["high"]["num"], record["high"]["den"])
            if got != high:
                raise ParseError(f"line {line_no}: high {got}")
        elif kind == "minimum":
            got = (record["low"]["num"], record["low"]["den"])
            if got != low:
                raise ParseError(f"line {line_no}: low {got}")


def check_corpus(data: dict) -> None:
    deadlines = data["deadlines"]
    longer = data["longer"]
    expect(deadlines, 1055, "31", [("maximum", None, (5, 1), "day"), ("maximum", None, (5, 1), "day")])
    expect(deadlines, 1157, "33", [("maximum", None, (1, 1), "day")])
    if by_line(deadlines, 1157)[0]["dayKind"] != "plain":
        raise ParseError("line 1157: next day is a plain day")
    expect(longer, 1103, "33", [("fixed", (1, 1), (1, 1), "year")])
    if by_line(deadlines, 1103):
        raise ParseError("line 1103: a year entered the kernel")
    expect(
        deadlines,
        1349,
        "40",
        [("fixed", (2, 1), (2, 1), "day"), ("maximum", None, (10, 1), "day")],
    )
    if [record["dayKind"] for record in by_line(deadlines, 1349)] != ["working", "plain"]:
        raise ParseError("line 1349: working days collapsed into plain days")
    expect(deadlines, 2632, "93", [("minimum", (5, 1), None, "day")])
    unresolved = data["unresolved"]
    if [(record["line"], record["article"], record["kind"]) for record in unresolved] != [(2635, "93", "same")]:
        raise ParseError(f"unresolved same-term: {unresolved}")
    expect(
        deadlines,
        3327,
        "128",
        [("minimum", (10, 1), None, "day"), ("maximum", None, (24, 1), "hour")],
    )
    expect(deadlines, 4164, "152", [("fixed", (10, 1), (10, 1), "day")])
    expect(
        deadlines,
        5883,
        "212",
        [("minimum", (5, 1), None, "day"), ("minimum", (5, 1), None, "day")],
    )
    copied = by_line(deadlines, 5883)[1]
    if not copied.get("sameTerm") or copied["antecedent"]["span"] != "day":
        raise ParseError("line 5883: same-term did not copy the five-day notice")
    if by_line(deadlines, 5883)[0].get("sameTerm"):
        raise ParseError("line 5883: the antecedent was marked as a copy")
    expect(
        deadlines,
        8757,
        "341",
        [
            ("fixed", (24, 1), (24, 1), "hour"),
            ("fixed", (3, 1), (3, 1), "day"),
            ("fixed", (10, 1), (10, 1), "day"),
        ],
    )
    expect(deadlines, 11706, "448", [("maximum", None, (1, 1), "day")])
    if by_line(deadlines, 11706)[0]["dayKind"] != "working":
        raise ParseError("line 11706: next working day lost its kind")
    expect(deadlines, 11742, "450", [("maximum", None, (20, 1), "day")])
    expect(deadlines, 11847, "453-2", [("minimum", (10, 1), None, "day")])
    if by_line(deadlines, 11847)[0]["dayKind"] != "calendar" or by_line(longer, 11847):
        raise ParseError("line 11847: calendar days or the three-month cap moved")
    expect(deadlines, 11421, "439", [("maximum", None, (1, 1), "day")])
    if [record["kind"] for record in by_line(data["unspecified"], 11421)] != ["immediate"]:
        raise ParseError("line 11421: негайно was dropped or duplicated")
    expect(longer, 12239, "463", [("fixed", (3, 1), (3, 1), "year")])
    expect(longer, 9006, "350-7", [("maximum", None, (6, 1), "month")])
    kept = deadlines + longer + data["unspecified"] + unresolved
    if any(record["line"] >= FINAL_LINE for record in kept):
        raise ParseError("final provisions stayed under the last article")
    for line_no in (3204, 3312, 7446, 1100, 4260, 6360, 8154, 11373, 1196, 797, 13283):
        if by_line(deadlines, line_no) or by_line(longer, line_no):
            raise ParseError(f"line {line_no} should not be a procedural term")
    for record in deadlines:
        if record["kind"] == "range" and (
            record["low"]["span"] != record["high"]["span"]
            or record["low"]["dayKind"] != record["high"]["dayKind"]
            or record["low"]["num"] * record["high"]["den"] > record["high"]["num"] * record["low"]["den"]
        ):
            raise ParseError(f"unordered deadline at line {record['line']}")
        if record["kind"] == "fixed" and record["low"] != record["high"]:
            raise ParseError(f"fixed ends differ at line {record['line']}")
        if record["kind"] in {"maximum", "minimum"} and ("low" in record) == ("high" in record):
            raise ParseError(f"one-sided deadline has both ends at line {record['line']}")
        if record["span"] not in KERNEL_SPANS:
            raise ParseError(f"kernel span {record['span']}")
    for record in deadlines + longer:
        if not record.get("sameTerm"):
            continue
        antecedent = record["antecedent"]
        if antecedent["kind"] != record["kind"] or antecedent["span"] != record["span"]:
            raise ParseError(f"same-term diverges at line {record['line']}")


def self_test() -> None:
    samples = [
        ("сімдесяти двох", (72, 1)),
        ("двадцяти чотирьох", (24, 1)),
        ("сорока восьми", (48, 1)),
        ("п'яти", (5, 1)),
        ("15", (15, 1)),
        ("48", (48, 1)),
    ]
    for phrase, frac in samples:
        found = read_number(phrase.split(), 0)
        if found is None or found[0] != frac:
            raise ParseError(f"{phrase}: {found}")
    advance = match_introducer("не пізніш як за 24 години".split(), 0)
    if advance != ("minimum", 4):
        raise ParseError(f"advance notice: {advance}")
    within = match_introducer("не пізніше ніж протягом 24 годин".split(), 0)
    if within != ("maximum", 4):
        raise ParseError(f"within: {within}")
    if code_of((33, 1)) != 330100 or code_of((12,)) != 120000:
        raise ParseError("code_of")
    samples_in = [
        ("не більше ніж на 24 години", "maximum", "hour", (24, 1)),
        ("не більш як на три години", "maximum", "hour", (3, 1)),
        ("не раніше як через шість місяців", "minimum", "month", (6, 1)),
        ("не раніш як через три місяці", "minimum", "month", (3, 1)),
        ("не раніше ніж через три роки", "minimum", "year", (3, 1)),
        ("на строк до тридцяти днів", "maximum", "day", (30, 1)),
    ]
    for phrase, kind, span, frac in samples_in:
        found = durations_in(phrase.split())
        if len(found) != 1 or found[0][1]["kind"] != kind or found[0][1]["span"] != span:
            raise ParseError(f"{phrase}: {found}")
        end = found[0][1].get("high") if kind == "maximum" else found[0][1].get("low")
        if end != frac:
            raise ParseError(f"{phrase}: {end}")
    for phrase in (
        "утрачає чинність через три місяці",
        "позбавлення волі на строк не більше трьох років",
        "покарання у виді позбавлення волі на строк до трьох років",
        "через рік",
    ):
        if durations_in(phrase.split()):
            raise ParseError(f"should be empty: {phrase}")


def counts_of(data: dict) -> dict[str, int]:
    deadlines = data["deadlines"]
    counts = {
        kind: sum(1 for record in deadlines if record["kind"] == kind)
        for kind in ("range", "fixed", "maximum", "minimum")
    }
    counts["longer"] = len(data["longer"])
    counts["unspecified"] = len(data["unspecified"])
    counts["unresolved"] = len(data["unresolved"])
    counts["sameTerm"] = sum(1 for record in deadlines + data["longer"] if record.get("sameTerm"))
    return counts


def lean_term(term: dict) -> str:
    span = {"hour": "hour", "day": "day", "fullDay": "fullDay"}[term["span"]]
    kind = {"plain": "plain", "working": "working", "calendar": "calendar"}[term["dayKind"]]
    return (
        f"{{ num := {term['num']}, den := {term['den']}, "
        f"span := Span.{span}, dayKind := DayKind.{kind} }}"
    )


def lean_bool(value: bool) -> str:
    return "true" if value else "false"


def lean_part(value: int | None) -> str:
    return "0" if value is None else str(value)


def emit_bound(record: dict, with_low: bool, with_high: bool) -> str:
    fields = [
        f"code := {record['code']}",
        f"headingOrdinal := {record['headingOrdinal']}",
        f"part := {lean_part(record['part'])}",
        f"index := {record['index']}",
        f"line := {record['line']}",
    ]
    if with_low:
        fields.append(f"low := {lean_term(record['low'])}")
    if with_high:
        fields.append(f"high := {lean_term(record['high'])}")
    fields.append(f"excluded := {lean_bool(record['excluded'])}")
    return "  { " + ", ".join(fields) + " },"


def emit_list(name: str, type_name: str, rows: list[str]) -> list[str]:
    if not rows:
        return [f"def {name} : List {type_name} := []", ""]
    return [f"def {name} : List {type_name} := [", *rows, "]", ""]


def emit_lean(data: dict) -> str:
    deadlines = data["deadlines"]
    counts = data["counts"]
    lines = [
        "import TspkDeadlines.Basic",
        "",
        "set_option maxHeartbeats 0",
        "set_option maxRecDepth 20000",
        "",
        "namespace TspkDeadlines.Generated",
        "",
        "open TspkDeadlines",
        "",
        f"/- Corpus commit `{data['corpusCommit']}`. -/",
        "",
    ]
    lines += emit_list(
        "deadlineRanges",
        "TermBound",
        [emit_bound(record, True, True) for record in deadlines if record["kind"] == "range"],
    )
    lines += emit_list(
        "deadlineFixed",
        "TermBound",
        [emit_bound(record, True, True) for record in deadlines if record["kind"] == "fixed"],
    )
    lines += emit_list(
        "deadlineMaxima",
        "TermCap",
        [emit_bound(record, False, True) for record in deadlines if record["kind"] == "maximum"],
    )
    lines += emit_list(
        "deadlineMinima",
        "TermFloor",
        [emit_bound(record, True, False) for record in deadlines if record["kind"] == "minimum"],
    )
    lines += [
        "def termBoundsOrdered (xs : List TermBound) : Bool :=",
        "  xs.all fun item =>",
        "    Term.wf item.low && Term.wf item.high && Term.le item.low item.high",
        "",
        "def termFixedOk (xs : List TermBound) : Bool :=",
        "  xs.all fun item =>",
        "    Term.wf item.low && Term.wf item.high && Term.eq item.low item.high",
        "",
        "def termCapsOk (xs : List TermCap) : Bool :=",
        "  xs.all fun item => Term.wf item.high",
        "",
        "def termFloorsOk (xs : List TermFloor) : Bool :=",
        "  xs.all fun item => Term.wf item.low",
        "",
        "theorem deadline_ranges_ordered : termBoundsOrdered deadlineRanges = true := by decide",
        "theorem deadline_fixed_equal : termFixedOk deadlineFixed = true := by decide",
        "theorem deadline_maxima_wf : termCapsOk deadlineMaxima = true := by decide",
        "theorem deadline_minima_wf : termFloorsOk deadlineMinima = true := by decide",
        "",
        f"theorem deadline_range_count : deadlineRanges.length = {counts['range']} := rfl",
        f"theorem deadline_fixed_count : deadlineFixed.length = {counts['fixed']} := rfl",
        f"theorem deadline_maximum_count : deadlineMaxima.length = {counts['maximum']} := rfl",
        f"theorem deadline_minimum_count : deadlineMinima.length = {counts['minimum']} := rfl",
        "",
        "end TspkDeadlines.Generated",
        "",
    ]
    return "\n".join(lines)


def build(corpus: Path, skeleton: Path) -> dict:
    self_test()
    if git_head(corpus) != CORPUS_COMMIT:
        raise SystemExit("source-of-truth HEAD is not the pinned commit")
    if git_head(skeleton) != SKELETON_COMMIT:
        raise SystemExit("skeleton HEAD is not the pinned commit")
    act = corpus / "acts" / NREG
    source_hash = sha256(act / "source.htm")
    meta = json.loads((act / "meta.json").read_text(encoding="utf-8"))
    if source_hash != SOURCE_SHA256 or meta["sha256"] != SOURCE_SHA256:
        raise SystemExit("ЦПК source.htm hash does not match the pin")
    if meta["nreg"] != NREG or meta["edition_date"] != EDITION_DATE:
        raise SystemExit("ЦПК meta.json does not match the pin")
    text_path = act / "text.md"
    parsed = walk(text_path.read_text(encoding="utf-8").splitlines())
    buckets = exported(parsed["buckets"])
    check_against_skeleton(
        [record for records in buckets.values() for record in records],
        skeleton_groups(skeleton),
    )
    data = {
        "corpusCommit": CORPUS_COMMIT,
        "skeletonCommit": SKELETON_COMMIT,
        "nreg": NREG,
        "editionDate": EDITION_DATE,
        "sourceSha256": SOURCE_SHA256,
        "textSha256": sha256(text_path),
        "articleCount": parsed["headings"],
        "deadlines": buckets["deadline"],
        "longer": buckets["longer"],
        "unspecified": buckets["unspecified"],
        "unresolved": buckets["unresolved"],
    }
    data["counts"] = counts_of(data)
    check_corpus(data)
    return data


def write_outputs(data: dict) -> None:
    data_path = ROOT / "data" / "deadlines.json"
    lean_path = ROOT / "TspkDeadlines" / "Generated.lean"
    data_path.parent.mkdir(parents=True, exist_ok=True)
    data_path.write_text(json.dumps(data, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    lean_path.write_text(emit_lean(data), encoding="utf-8")


def main() -> None:
    corpus = Path(sys.argv[1]) if len(sys.argv) > 1 else DEFAULT_CORPUS
    skeleton = Path(sys.argv[2]) if len(sys.argv) > 2 else DEFAULT_SKELETON
    data = build(corpus, skeleton)
    write_outputs(data)
    for key in ("range", "fixed", "maximum", "minimum", "longer", "unspecified", "unresolved", "sameTerm"):
        print(f"{key} {data['counts'][key]}")
    from collections import Counter
    print("spans", Counter(record["span"] for record in data["deadlines"]))
    print("dayKind", Counter(record["dayKind"] for record in data["deadlines"]))
    print("longer", Counter(record["span"] for record in data["longer"]))
    print("open", Counter(record["kind"] for record in data["unspecified"]))


if __name__ == "__main__":
    main()
