///|
test "problem1_default" {
  assert_eq(@problems.two_sum([2, 7, 11, 15], 9), [0, 1])
  assert_eq(@problems.two_sum([3, 2, 4], 6), [1, 2])
  assert_eq(@problems.two_sum([3, 3], 6), [0, 1])
}
