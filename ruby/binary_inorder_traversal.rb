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
# @return {Integer[]}
def inorder_traversal(root)
  result = []
  return result if root.nil?

  iot(root, result)

  result
end

def iot(node, result)
  return result if node.nil?

  iot(node.left, result)
  result << node.val
  iot(node.right, result)
  result
end
