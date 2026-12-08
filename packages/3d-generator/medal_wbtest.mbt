///|
test "canonical orientation and physical mirror produce identical models" {
  let canonical = generate_medal("1011 0110 0001 1010", mode="lite")
  let physical = generate_medal(
    "1011011000011010",
    mode="lite",
    orientation="physical",
    mirror=true,
  )
  assert_eq(canonical, physical)
  assert_eq(get(canonical, "rows"), ["1101", "0110", "1000", "0101"].to_json())
  assert_eq(
    get(canonical, "filename"),
    "medal_1101011010000101_lite.scad".to_json(),
  )
}
