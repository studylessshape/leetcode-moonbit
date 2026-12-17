///|
test "problem2_default" {
  assert_eq(
    @problems.add_two_numbers(
      @structs.ListNode::from_array([9, 9, 9, 9, 9, 9, 9]).unwrap(),
      @structs.ListNode::from_array([9, 9, 9, 9]).unwrap(),
    ),
    @structs.ListNode::from_array([8, 9, 9, 9, 0, 0, 0, 1]).unwrap(),
  )
  assert_eq(
    @problems.add_two_numbers(
      @structs.ListNode::from_array([2, 4, 3]).unwrap(),
      @structs.ListNode::from_array([5, 6, 4]).unwrap(),
    ),
    @structs.ListNode::from_array([7, 0, 8]).unwrap(),
  )
  assert_eq(
    @problems.add_two_numbers(
      @structs.ListNode::from_array([0]).unwrap(),
      @structs.ListNode::from_array([0]).unwrap(),
    ),
    @structs.ListNode::from_array([0]).unwrap(),
  )
}
