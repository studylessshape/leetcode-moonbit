///|
/// 来源 https://leetcode.cn/problems/two-sum/description/
pub fn two_sum(nums : Array[Int32], target : Int32) -> Array[Int32] {
  let mut i = 0
  let mut j = 1
  for ; i < nums.length() && j < nums.length(); {
    if nums[i] + nums[j] == target {
      break
    }

    j += 1
    if j >= nums.length() {
      i += 1
      j = i + 1
    }
  }

  return [i, j]
}
