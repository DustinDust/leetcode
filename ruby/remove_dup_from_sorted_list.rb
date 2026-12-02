# Definition for singly-linked list.
# class ListNode
#     attr_accessor :val, :next
#     def initialize(val = 0, _next = nil)
#         @val = val
#         @next = _next
#     end
# end
#
# @param {ListNode} head
# @return {ListNode}
def delete_duplicates(head)
  ptr = head
  while ptr && ptr.next.nil
    if ptr.val == ptr.next.val
      ptr.next = ptr.next.next
    else
      ptr = ptr.next
    end
  end
  head
end
