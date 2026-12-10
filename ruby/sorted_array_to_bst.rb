# Definition for a binary tree node.
# class TreeNode
#     attr_accessor :val, :left, :right
#     def initialize(val = 0, left = nil, right = nil)
#         @val = val
#         @left = left
#         @right = right
#     end
# end
# @param {Integer[]} nums
# @return {TreeNode}
def sorted_array_to_bst(nums)
  return nil if nums.empty?
  return TreeNode.new(nums[0]) if nums.length == 1

  mid = nums.length / 2
  left = sorted_array_to_bst(nums.take(mid))
  right = sorted_array_to_bst(nums.drop(mid + 1))

  TreeNode.new(nums[mid], left, right)
end
