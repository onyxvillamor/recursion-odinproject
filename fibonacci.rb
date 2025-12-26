
# Iterative Fibonacci
def fibs(n)
  return [] if n <= 0
  return [0] if n == 1

  sequence = [0, 1]
  while sequence.length < n
    sequence << sequence[-1] + sequence[-2]
  end

  sequence
end

# Recursive Fibonacci
def fibs_rec(n)
  puts 'This was printed recursively'  # for testing recursion

  return [] if n <= 0
  return [0] if n == 1
  return [0, 1] if n == 2

  sequence = fibs_rec(n - 1)
  sequence << sequence[-1] + sequence[-2]
end

# -------------------------
# Testing
# -------------------------
if __FILE__ == $0
  puts "Iterative Fibonacci:"
  p fibs(8)   # => [0, 1, 1, 2, 3, 5, 8, 13]
  p fibs(1)   # => [0]
  p fibs(0)   # => []

  puts "\nRecursive Fibonacci:"
  p fibs_rec(8)  # => [0, 1, 1, 2, 3, 5, 8, 13]
end
