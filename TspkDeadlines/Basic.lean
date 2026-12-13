/-
Procedural deadlines of the Civil Procedure Code whose length is already
a number of hours, days, or full days (`доба`).

A day is not an hour count, and a full day is not a day. `Term.le` compares
two ends only when the span and the day kind are the same. Seventy-two hours
are therefore not three full days. A maximum stores only the high end. A
minimum stores only the low end. `part = 0` means the article has no numbered
`N\.` line before this record.
-/
namespace TspkDeadlines

inductive Span
  | hour
  | day
  | fullDay
deriving Repr, DecidableEq, BEq, Inhabited

/-- `working` is `робочий день`. `calendar` is `календарний день`. -/
inductive DayKind
  | plain
  | working
  | calendar
deriving Repr, DecidableEq, BEq, Inhabited

structure Term where
  num : Nat
  den : Nat
  span : Span
  dayKind : DayKind
deriving Repr, DecidableEq, BEq, Inhabited

def Term.wf (t : Term) : Bool :=
  decide (0 < t.num) && decide (0 < t.den) && decide (Nat.gcd t.num t.den = 1)

def Term.le (a b : Term) : Bool :=
  (a.span == b.span) && (a.dayKind == b.dayKind) &&
    decide (a.num * b.den ≤ b.num * a.den)

def Term.eq (a b : Term) : Bool :=
  decide (a.num = b.num) && decide (a.den = b.den) &&
    (a.span == b.span) && (a.dayKind == b.dayKind)

/-- Both ends are present and use one span. A fixed period has `low = high`. -/
structure TermBound where
  code : Nat
  headingOrdinal : Nat
  part : Nat
  index : Nat
  line : Nat
  low : Term
  high : Term
  excluded : Bool
deriving Repr, DecidableEq, BEq

/-- High end only: `не пізніше N`, `строком до N`, `не більше N`. -/
structure TermCap where
  code : Nat
  headingOrdinal : Nat
  part : Nat
  index : Nat
  line : Nat
  high : Term
  excluded : Bool
deriving Repr, DecidableEq, BEq

/-- Low end only: `не менше N`, `не пізніше ніж за N`. -/
structure TermFloor where
  code : Nat
  headingOrdinal : Nat
  part : Nat
  index : Nat
  line : Nat
  low : Term
  excluded : Bool
deriving Repr, DecidableEq, BEq

theorem hour_is_not_a_full_day :
    Term.eq
        { num := 72, den := 1, span := Span.hour, dayKind := DayKind.plain }
        { num := 3, den := 1, span := Span.fullDay, dayKind := DayKind.plain }
      = false := by decide

end TspkDeadlines
