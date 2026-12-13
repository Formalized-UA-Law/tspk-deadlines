import TspkDeadlines.Basic

set_option maxHeartbeats 0
set_option maxRecDepth 20000

namespace TspkDeadlines.Generated

open TspkDeadlines

/- Corpus commit `736055ecb1cecf8a1a739a04ae59545ebcbd44fd`. -/

def deadlineRanges : List TermBound := []

def deadlineFixed : List TermBound := [
  { code := 390000, headingOrdinal := 1, part := 3, index := 1, line := 1304, low := { num := 10, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 10, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 400000, headingOrdinal := 1, part := 7, index := 1, line := 1349, low := { num := 2, den := 1, span := Span.day, dayKind := DayKind.working }, high := { num := 2, den := 1, span := Span.day, dayKind := DayKind.working }, excluded := false },
  { code := 840000, headingOrdinal := 1, part := 7, index := 1, line := 2437, low := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 1160000, headingOrdinal := 1, part := 5, index := 1, line := 3033, low := { num := 10, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 10, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 1410000, headingOrdinal := 1, part := 8, index := 1, line := 3705, low := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 1420000, headingOrdinal := 1, part := 6, index := 1, line := 3750, low := { num := 15, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 15, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 1520000, headingOrdinal := 1, part := 4, index := 1, line := 4164, low := { num := 10, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 10, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 1540000, headingOrdinal := 1, part := 6, index := 1, line := 4254, low := { num := 10, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 10, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 1550000, headingOrdinal := 1, part := 2, index := 1, line := 4278, low := { num := 20, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 20, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 1550000, headingOrdinal := 1, part := 6, index := 3, line := 4290, low := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 1550000, headingOrdinal := 1, part := 7, index := 4, line := 4293, low := { num := 20, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 20, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 1580000, headingOrdinal := 1, part := 7, index := 3, line := 4365, low := { num := 90, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 90, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 1580000, headingOrdinal := 1, part := 12, index := 4, line := 4380, low := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 1590000, headingOrdinal := 1, part := 2, index := 1, line := 4404, low := { num := 20, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 20, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 1650000, headingOrdinal := 1, part := 6, index := 4, line := 4596, low := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 1670000, headingOrdinal := 1, part := 1, index := 1, line := 4623, low := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 1670000, headingOrdinal := 1, part := 1, index := 2, line := 4623, low := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 1700000, headingOrdinal := 1, part := 1, index := 1, line := 4701, low := { num := 15, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 15, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 1720000, headingOrdinal := 1, part := 1, index := 1, line := 4773, low := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 1720000, headingOrdinal := 1, part := 2, index := 2, line := 4779, low := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 1850000, headingOrdinal := 1, part := 1, index := 1, line := 5166, low := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 1870000, headingOrdinal := 1, part := 1, index := 1, line := 5283, low := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 1870000, headingOrdinal := 1, part := 7, index := 5, line := 5337, low := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 1890000, headingOrdinal := 1, part := 3, index := 1, line := 5436, low := { num := 60, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 60, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 2100000, headingOrdinal := 1, part := 2, index := 3, line := 5850, low := { num := 30, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 30, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 2490000, headingOrdinal := 1, part := 1, index := 1, line := 6564, low := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 2500000, headingOrdinal := 1, part := 5, index := 2, line := 6627, low := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 2560000, headingOrdinal := 1, part := 1, index := 1, line := 6822, low := { num := 10, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 10, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 2690000, headingOrdinal := 1, part := 3, index := 1, line := 7350, low := { num := 10, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 10, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 2700000, headingOrdinal := 1, part := 3, index := 1, line := 7377, low := { num := 10, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 10, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 2710000, headingOrdinal := 1, part := 3, index := 1, line := 7398, low := { num := 10, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 10, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 2720000, headingOrdinal := 1, part := 3, index := 1, line := 7413, low := { num := 2, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 2, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 2720000, headingOrdinal := 1, part := 5, index := 2, line := 7422, low := { num := 2, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 2, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 2780000, headingOrdinal := 1, part := 1, index := 1, line := 7632, low := { num := 15, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 15, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 2780000, headingOrdinal := 1, part := 3, index := 2, line := 7638, low := { num := 10, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 10, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 2790000, headingOrdinal := 1, part := 2, index := 1, line := 7647, low := { num := 30, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 30, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 2790000, headingOrdinal := 1, part := 3, index := 2, line := 7653, low := { num := 30, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 30, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 2840000, headingOrdinal := 1, part := 2, index := 1, line := 7740, low := { num := 30, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 30, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 2840000, headingOrdinal := 1, part := 3, index := 2, line := 7743, low := { num := 20, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 20, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 2860000, headingOrdinal := 1, part := 2, index := 1, line := 7809, low := { num := 15, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 15, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 3400000, headingOrdinal := 1, part := 4, index := 1, line := 8751, low := { num := 24, den := 1, span := Span.hour, dayKind := DayKind.plain }, high := { num := 24, den := 1, span := Span.hour, dayKind := DayKind.plain }, excluded := false },
  { code := 3410000, headingOrdinal := 1, part := 1, index := 1, line := 8757, low := { num := 24, den := 1, span := Span.hour, dayKind := DayKind.plain }, high := { num := 24, den := 1, span := Span.hour, dayKind := DayKind.plain }, excluded := false },
  { code := 3410000, headingOrdinal := 1, part := 1, index := 2, line := 8757, low := { num := 3, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 3, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 3410000, headingOrdinal := 1, part := 1, index := 3, line := 8757, low := { num := 10, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 10, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 3440000, headingOrdinal := 1, part := 2, index := 1, line := 8802, low := { num := 24, den := 1, span := Span.hour, dayKind := DayKind.plain }, high := { num := 24, den := 1, span := Span.hour, dayKind := DayKind.plain }, excluded := false },
  { code := 3540000, headingOrdinal := 1, part := 1, index := 1, line := 9288, low := { num := 30, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 30, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 3540000, headingOrdinal := 1, part := 1, index := 2, line := 9288, low := { num := 15, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 15, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 3540000, headingOrdinal := 1, part := 1, index := 3, line := 9291, low := { num := 10, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 10, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 3540000, headingOrdinal := 1, part := 2, index := 4, line := 9306, low := { num := 30, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 30, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 3540000, headingOrdinal := 1, part := 2, index := 5, line := 9309, low := { num := 15, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 15, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 3570000, headingOrdinal := 1, part := 3, index := 2, line := 9399, low := { num := 10, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 10, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 3570000, headingOrdinal := 1, part := 6, index := 3, line := 9420, low := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 3570000, headingOrdinal := 1, part := 6, index := 4, line := 9420, low := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 3680000, headingOrdinal := 1, part := 2, index := 1, line := 9663, low := { num := 15, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 15, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 3710000, headingOrdinal := 1, part := 1, index := 1, line := 9726, low := { num := 60, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 60, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 3710000, headingOrdinal := 1, part := 1, index := 2, line := 9726, low := { num := 30, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 30, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 3900000, headingOrdinal := 1, part := 1, index := 1, line := 10107, low := { num := 30, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 30, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 3900000, headingOrdinal := 1, part := 2, index := 2, line := 10116, low := { num := 30, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 30, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 3930000, headingOrdinal := 1, part := 3, index := 2, line := 10215, low := { num := 10, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 10, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 3930000, headingOrdinal := 1, part := 5, index := 3, line := 10239, low := { num := 20, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 20, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 3930000, headingOrdinal := 1, part := 5, index := 4, line := 10239, low := { num := 20, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 20, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 3990000, headingOrdinal := 1, part := 1, index := 1, line := 10446, low := { num := 10, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 10, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 4010000, headingOrdinal := 1, part := 1, index := 1, line := 10470, low := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 4020000, headingOrdinal := 1, part := 2, index := 1, line := 10500, low := { num := 15, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 15, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 4070000, headingOrdinal := 1, part := 1, index := 1, line := 10623, low := { num := 60, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 60, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 4070000, headingOrdinal := 1, part := 1, index := 2, line := 10623, low := { num := 30, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 30, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 4240000, headingOrdinal := 1, part := 1, index := 1, line := 10986, low := { num := 30, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 30, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 4240000, headingOrdinal := 1, part := 1, index := 2, line := 10989, low := { num := 30, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 30, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 4240000, headingOrdinal := 1, part := 1, index := 3, line := 10992, low := { num := 30, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 30, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 4240000, headingOrdinal := 1, part := 1, index := 4, line := 10995, low := { num := 30, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 30, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 4240000, headingOrdinal := 1, part := 1, index := 6, line := 11001, low := { num := 30, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 30, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 4240000, headingOrdinal := 1, part := 2, index := 7, line := 11013, low := { num := 30, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 30, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 4270000, headingOrdinal := 1, part := 2, index := 1, line := 11097, low := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 4290000, headingOrdinal := 1, part := 1, index := 1, line := 11127, low := { num := 30, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 30, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 4310000, headingOrdinal := 1, part := 4, index := 1, line := 11247, low := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 4340000, headingOrdinal := 1, part := 2, index := 1, line := 11322, low := { num := 10, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 10, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 4380000, headingOrdinal := 1, part := 3, index := 1, line := 11412, low := { num := 10, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 10, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 4400000, headingOrdinal := 1, part := 3, index := 1, line := 11433, low := { num := 10, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 10, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 4480000, headingOrdinal := 1, part := 5, index := 1, line := 11703, low := { num := 4, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 4, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 4530200, headingOrdinal := 1, part := 1, index := 1, line := 11841, low := { num := 10, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 10, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 4530300, headingOrdinal := 1, part := 1, index := 1, line := 11865, low := { num := 10, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 10, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 4540000, headingOrdinal := 1, part := 5, index := 1, line := 11961, low := { num := 90, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 90, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 4540000, headingOrdinal := 1, part := 5, index := 2, line := 11961, low := { num := 90, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 90, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 4560000, headingOrdinal := 1, part := 2, index := 2, line := 12068, low := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 4570000, headingOrdinal := 1, part := 1, index := 1, line := 12074, low := { num := 30, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 30, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 4800000, headingOrdinal := 1, part := 3, index := 1, line := 12662, low := { num := 10, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 10, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 4850000, headingOrdinal := 1, part := 1, index := 1, line := 12788, low := { num := 15, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 15, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 4850000, headingOrdinal := 1, part := 2, index := 2, line := 12791, low := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 4870000, headingOrdinal := 1, part := 6, index := 1, line := 12875, low := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 4930000, headingOrdinal := 1, part := 3, index := 1, line := 13004, low := { num := 30, den := 1, span := Span.day, dayKind := DayKind.plain }, high := { num := 30, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
]

def deadlineMaxima : List TermCap := [
  { code := 310000, headingOrdinal := 1, part := 3, index := 1, line := 1055, high := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 310000, headingOrdinal := 1, part := 3, index := 2, line := 1055, high := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 310000, headingOrdinal := 1, part := 6, index := 3, line := 1064, high := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 330000, headingOrdinal := 1, part := 16, index := 1, line := 1157, high := { num := 1, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 390000, headingOrdinal := 1, part := 3, index := 2, line := 1307, high := { num := 2, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 400000, headingOrdinal := 1, part := 7, index := 2, line := 1349, high := { num := 10, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 1160000, headingOrdinal := 1, part := 5, index := 2, line := 3033, high := { num := 1, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 1180000, headingOrdinal := 1, part := 2, index := 1, line := 3108, high := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 1270000, headingOrdinal := 1, part := 7, index := 1, line := 3252, high := { num := 1, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 1280000, headingOrdinal := 1, part := 11, index := 3, line := 3327, high := { num := 24, den := 1, span := Span.hour, dayKind := DayKind.plain }, excluded := false },
  { code := 1350000, headingOrdinal := 1, part := 7, index := 1, line := 3531, high := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 1530000, headingOrdinal := 1, part := 1, index := 1, line := 4173, high := { num := 2, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 1530000, headingOrdinal := 1, part := 2, index := 2, line := 4179, high := { num := 2, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 1530000, headingOrdinal := 1, part := 5, index := 3, line := 4188, high := { num := 3, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 1540000, headingOrdinal := 1, part := 6, index := 2, line := 4254, high := { num := 1, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 1550000, headingOrdinal := 1, part := 5, index := 2, line := 4287, high := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 1560000, headingOrdinal := 1, part := 2, index := 1, line := 4302, high := { num := 1, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 1560000, headingOrdinal := 1, part := 3, index := 2, line := 4305, high := { num := 1, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 1580000, headingOrdinal := 1, part := 2, index := 1, line := 4350, high := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 1580000, headingOrdinal := 1, part := 3, index := 2, line := 4353, high := { num := 1, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 1650000, headingOrdinal := 1, part := 2, index := 1, line := 4578, high := { num := 10, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 1650000, headingOrdinal := 1, part := 4, index := 2, line := 4584, high := { num := 1, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 1650000, headingOrdinal := 1, part := 5, index := 3, line := 4590, high := { num := 2, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 1650000, headingOrdinal := 1, part := 8, index := 5, line := 4602, high := { num := 10, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 1690000, headingOrdinal := 1, part := 1, index := 1, line := 4683, high := { num := 1, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 1700000, headingOrdinal := 1, part := 6, index := 2, line := 4743, high := { num := 2, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 1710000, headingOrdinal := 1, part := 1, index := 1, line := 4755, high := { num := 1, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 1710000, headingOrdinal := 1, part := 3, index := 2, line := 4767, high := { num := 2, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 1840000, headingOrdinal := 1, part := 1, index := 1, line := 5157, high := { num := 1, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 1850000, headingOrdinal := 1, part := 5, index := 2, line := 5226, high := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 1860000, headingOrdinal := 1, part := 2, index := 1, line := 5268, high := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 1860000, headingOrdinal := 1, part := 2, index := 2, line := 5268, high := { num := 1, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 1870000, headingOrdinal := 1, part := 1, index := 2, line := 5286, high := { num := 1, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 1870000, headingOrdinal := 1, part := 3, index := 3, line := 5325, high := { num := 2, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 1870000, headingOrdinal := 1, part := 6, index := 4, line := 5334, high := { num := 2, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 1870000, headingOrdinal := 1, part := 11, index := 6, line := 5349, high := { num := 1, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 1870000, headingOrdinal := 1, part := 12, index := 7, line := 5352, high := { num := 1, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 1890000, headingOrdinal := 1, part := 3, index := 2, line := 5436, high := { num := 30, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 1960000, headingOrdinal := 1, part := 2, index := 1, line := 5520, high := { num := 30, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 1980000, headingOrdinal := 1, part := 3, index := 1, line := 5610, high := { num := 2, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 1980000, headingOrdinal := 1, part := 3, index := 2, line := 5613, high := { num := 2, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 2040000, headingOrdinal := 1, part := 3, index := 1, line := 5760, high := { num := 1, den := 1, span := Span.day, dayKind := DayKind.working }, excluded := false },
  { code := 2040000, headingOrdinal := 1, part := 3, index := 2, line := 5760, high := { num := 1, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 2050000, headingOrdinal := 1, part := 1, index := 1, line := 5769, high := { num := 30, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 2100000, headingOrdinal := 1, part := 1, index := 1, line := 5847, high := { num := 60, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 2100000, headingOrdinal := 1, part := 1, index := 2, line := 5847, high := { num := 1, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 2120000, headingOrdinal := 1, part := 3, index := 3, line := 5892, high := { num := 1, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 2440000, headingOrdinal := 1, part := 1, index := 1, line := 6423, high := { num := 10, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 2460000, headingOrdinal := 1, part := 2, index := 1, line := 6465, high := { num := 20, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 2480000, headingOrdinal := 1, part := 3, index := 1, line := 6546, high := { num := 1, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 2490000, headingOrdinal := 1, part := 4, index := 2, line := 6573, high := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 2500000, headingOrdinal := 1, part := 3, index := 1, line := 6621, high := { num := 1, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 2530000, headingOrdinal := 1, part := 1, index := 1, line := 6729, high := { num := 90, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 2540000, headingOrdinal := 1, part := 1, index := 1, line := 6774, high := { num := 10, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 2590000, headingOrdinal := 1, part := 6, index := 1, line := 6954, high := { num := 10, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 2590000, headingOrdinal := 1, part := 6, index := 2, line := 6954, high := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 2590000, headingOrdinal := 1, part := 6, index := 3, line := 6957, high := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 2750000, headingOrdinal := 1, part := 1, index := 1, line := 7581, high := { num := 60, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 2790000, headingOrdinal := 1, part := 4, index := 3, line := 7662, high := { num := 30, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 2790000, headingOrdinal := 1, part := 7, index := 4, line := 7680, high := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 2930000, headingOrdinal := 1, part := 5, index := 1, line := 8025, high := { num := 2, den := 1, span := Span.day, dayKind := DayKind.working }, excluded := false },
  { code := 3120000, headingOrdinal := 1, part := 4, index := 1, line := 8391, high := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 3130000, headingOrdinal := 1, part := 5, index := 1, line := 8415, high := { num := 30, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 3450000, headingOrdinal := 1, part := 1, index := 1, line := 8808, high := { num := 24, den := 1, span := Span.hour, dayKind := DayKind.plain }, excluded := false },
  { code := 3500500, headingOrdinal := 1, part := 2, index := 1, line := 8982, high := { num := 72, den := 1, span := Span.hour, dayKind := DayKind.plain }, excluded := false },
  { code := 3500800, headingOrdinal := 1, part := 1, index := 1, line := 9012, high := { num := 1, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 3500800, headingOrdinal := 1, part := 2, index := 2, line := 9015, high := { num := 1, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 3570000, headingOrdinal := 1, part := 1, index := 1, line := 9390, high := { num := 1, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 3580000, headingOrdinal := 1, part := 3, index := 1, line := 9459, high := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 3590000, headingOrdinal := 1, part := 2, index := 1, line := 9471, high := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 3710000, headingOrdinal := 1, part := 2, index := 3, line := 9729, high := { num := 15, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 3930000, headingOrdinal := 1, part := 1, index := 1, line := 10206, high := { num := 1, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 3940000, headingOrdinal := 1, part := 9, index := 1, line := 10326, high := { num := 20, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 4240000, headingOrdinal := 1, part := 1, index := 5, line := 10998, high := { num := 30, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 4310000, headingOrdinal := 1, part := 7, index := 2, line := 11259, high := { num := 2, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 4390000, headingOrdinal := 1, part := 2, index := 1, line := 11421, high := { num := 1, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 4480000, headingOrdinal := 1, part := 6, index := 2, line := 11706, high := { num := 1, den := 1, span := Span.day, dayKind := DayKind.working }, excluded := false },
  { code := 4500000, headingOrdinal := 1, part := 1, index := 1, line := 11742, high := { num := 20, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 4530100, headingOrdinal := 1, part := 5, index := 1, line := 11829, high := { num := 30, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 4560000, headingOrdinal := 1, part := 1, index := 1, line := 12065, high := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 4570000, headingOrdinal := 1, part := 8, index := 2, line := 12113, high := { num := 1, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 4790000, headingOrdinal := 1, part := 10, index := 1, line := 12650, high := { num := 1, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 4800000, headingOrdinal := 1, part := 9, index := 2, line := 12680, high := { num := 1, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 4820000, headingOrdinal := 1, part := 3, index := 1, line := 12701, high := { num := 1, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 4850000, headingOrdinal := 1, part := 5, index := 3, line := 12803, high := { num := 1, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 4870000, headingOrdinal := 1, part := 7, index := 2, line := 12878, high := { num := 1, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
]

def deadlineMinima : List TermFloor := [
  { code := 490000, headingOrdinal := 1, part := 3, index := 1, line := 1610, low := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 930000, headingOrdinal := 1, part := 3, index := 1, line := 2632, low := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 1280000, headingOrdinal := 1, part := 5, index := 1, line := 3276, low := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 1280000, headingOrdinal := 1, part := 11, index := 2, line := 3327, low := { num := 10, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 2120000, headingOrdinal := 1, part := 2, index := 1, line := 5883, low := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 2120000, headingOrdinal := 1, part := 2, index := 2, line := 5883, low := { num := 5, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 3000000, headingOrdinal := 1, part := 7, index := 1, line := 8157, low := { num := 15, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 4530200, headingOrdinal := 1, part := 3, index := 2, line := 11847, low := { num := 10, den := 1, span := Span.day, dayKind := DayKind.calendar }, excluded := false },
  { code := 4670000, headingOrdinal := 1, part := 2, index := 1, line := 12320, low := { num := 10, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 4730000, headingOrdinal := 1, part := 2, index := 1, line := 12428, low := { num := 10, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
  { code := 4770000, headingOrdinal := 1, part := 5, index := 1, line := 12563, low := { num := 10, den := 1, span := Span.day, dayKind := DayKind.plain }, excluded := false },
]

def termBoundsOrdered (xs : List TermBound) : Bool :=
  xs.all fun item =>
    Term.wf item.low && Term.wf item.high && Term.le item.low item.high

def termFixedOk (xs : List TermBound) : Bool :=
  xs.all fun item =>
    Term.wf item.low && Term.wf item.high && Term.eq item.low item.high

def termCapsOk (xs : List TermCap) : Bool :=
  xs.all fun item => Term.wf item.high

def termFloorsOk (xs : List TermFloor) : Bool :=
  xs.all fun item => Term.wf item.low

theorem deadline_ranges_ordered : termBoundsOrdered deadlineRanges = true := by decide
theorem deadline_fixed_equal : termFixedOk deadlineFixed = true := by decide
theorem deadline_maxima_wf : termCapsOk deadlineMaxima = true := by decide
theorem deadline_minima_wf : termFloorsOk deadlineMinima = true := by decide

theorem deadline_range_count : deadlineRanges.length = 0 := rfl
theorem deadline_fixed_count : deadlineFixed.length = 90 := rfl
theorem deadline_maximum_count : deadlineMaxima.length = 86 := rfl
theorem deadline_minimum_count : deadlineMinima.length = 11 := rfl

end TspkDeadlines.Generated
