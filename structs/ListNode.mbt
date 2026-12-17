// Main package file for your library code.
// Put public APIs and shared helpers here.
// Keep blocks small and focused for easy refactors.

///|
#derive(Debug, Eq)
pub(all) struct ListNode[T] {
  mut val : T
  mut next : ListNode[T]?
}

///|
pub impl[T : Show] Show for ListNode[T] with fn to_string(self) {
  "\{self.val}\{if self.next is Some(next) {" -> \{next}"} else {""}}"
  // "{ val : \{self.val}, next: \{if self.next is Some(next) {"\{next}"} else {"None"}} }"
}

///|
pub extend ListNode with Debug::{to_repr}

///|
pub fn[T] ListNode::ListNode(
  val : T,
  next~ : ListNode[T]? = None,
) -> ListNode[T] {
  { val, next, }
}

///|
/// 使用数组新建一个链表
/// 
/// 如果数组为空，则会返回None
pub fn[T] ListNode::from_array(arr : Array[T]) -> ListNode[T]? {
  if arr.length() == 0 {
    return None
  }

  let root = ListNode::ListNode(arr[0])
  let mut last_node = root
  let arr_iter = arr.iter()
  // skip first value
  ignore(arr_iter.next())

  for v in arr_iter {
    let new_node = ListNode::ListNode(v)
    last_node.next = Some(new_node)
    last_node = new_node
  }

  Some(root)
}
