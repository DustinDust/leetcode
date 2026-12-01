# @param {Integer} n
# @return {Integer}
def climb_stairs(n)
  result = 0
  mem_hash = {}
 
  result += climb_mem(n, mem_hash)

  return result
end

def climb_mem(n, mem)
  if n == 1
    return 1
  end

  if n == 2
    return 2
  end

  if mem[n] != nil
    return mem[n]
  else
    mem[n] = climb_mem(n-1, mem) + climb_mem(n-2, mem)

    return mem[n]
  end
end

# ALTERNATIVE SOLUTION #1
# Uses less memory because we don't use memoized recursion
def climb_stairs_1(n)
  return n if n <= 2

  dp = Array.new(n+1, 0) # filled array size n+1 so we can index to n instead of n-1, filled with 0s
  dp [1] = 1
  dp [2] = 2

  (3..n).each do |i|
    dp[i] = dp[i-1] + dp[i-2]
  end

  return dp[n]
end

