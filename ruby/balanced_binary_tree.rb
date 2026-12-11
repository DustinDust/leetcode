# Definition for a binary tree node.
# class TreeNode
#     attr_accessor :val, :left, :right
#     def initialize(val = 0, left = nil, right = nil)
#         @val = val
#         @left = left
#         @right = right
#     end
# end
# @param {TreeNode} root
# @return {Boolean}
def is_balanced(root)
  return helper(root) != -1
end

# returns -1 if not a height balanced tree. Otherwise return height balanced tree's height
def helper(root)
  return 0 if root.nil?

  helper_l = helper(root.left)
  helper_r = helper(root.right)
  return -1 if (helper_l - helper_r).abs > 1 || helper_l == -1 || helper_r == -1

  1 + [helper_l, helper_r].max
end
