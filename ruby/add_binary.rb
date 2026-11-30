# @param {String} a
# @param {String} b
# @return {String}
def add_binary(a, b)
  carry = 0
  max_len = [a.length, b.length].max
  rev_a = a.reverse
  rev_b = b.reverse
  res = ""

  (0...max_len).each do |i|
    ca = if i < a.length
      rev_a[i].to_i
    else
      0
    end
    cb = if i < b.length
      rev_b[i].to_i
    else
      0
    end

    res << ((ca + cb + carry)%2).to_s

    carry = (ca + cb + carry) / 2
  end

  if carry == 1
    res << "1"
  end

  res.reverse
end
