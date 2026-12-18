///|
test "problem3_default" {
  assert_eq(@problems.length_of_longest_substring("abcabcbb"), 3)
  assert_eq(@problems.length_of_longest_substring("bbbbb"), 1)
  assert_eq(@problems.length_of_longest_substring("pwwkew"), 3)
}
