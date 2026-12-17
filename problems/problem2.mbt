///|
/// 来源 https://leetcode.cn/problems/add-two-numbers/
pub fn add_two_numbers(
  l1 : @structs.ListNode[Int32],
  l2 : @structs.ListNode[Int32],
) -> @structs.ListNode[Int32] {
  let mut overflow = false
  let root = @structs.ListNode::@structs.ListNode(0)
  let mut currentNode = root
  let mut n1 = Some(l1)
  let mut n2 = Some(l2)

  while true {
    if n1 is Some(l1) && n2 is Some(l2) {
      currentNode.val = l1.val + l2.val
      n1 = l1.next
      n2 = l2.next
    } else if n1 is Some(l1) {
      currentNode.val = l1.val
      n1 = l1.next
    } else if n2 is Some(l2) {
      currentNode.val = l2.val
      n2 = l2.next
    }

    if overflow {
      currentNode.val += 1
    }

    overflow = currentNode.val >= 10
    currentNode.val = currentNode.val % 10

    if n1 is None && n2 is None && !overflow {
      break
    }

    currentNode.next = Some(@structs.ListNode::@structs.ListNode(0))
    currentNode = currentNode.next.unwrap()
  }

  root
}
