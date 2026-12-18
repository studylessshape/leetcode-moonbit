///|
/// 来源：https://leetcode.cn/problems/longest-substring-without-repeating-characters/description/
pub fn length_of_longest_substring(s : String) -> Int32 {
  let hash : @hashset.HashSet[UInt16] = HashSet([])
  let mut max = 0
  for i = 0; i < s.length(); i = i + 1 {
    hash.clear()
    let mut ri = i
    while ri < s.length() && hash.insert_and_check(s[ri]) {
      ri += 1
    }
    max = @cmp.maximum(max, hash.length())
  }

  max
}
