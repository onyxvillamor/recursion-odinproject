def merge_sort(array)
  return array if array.length <= 1  # base case

  mid = array.length / 2
  left = merge_sort(array[0...mid])
  right = merge_sort(array[mid..-1])

  merge(left, right)
end

def merge(left, right)
  sorted = []

  until left.empty? || right.empty?
    if left.first <= right.first
      sorted << left.shift
    else
      sorted << right.shift
    end
  end

  sorted + left + right  # add any remaining elements
end

# Test Examples
p merge_sort([])                     # => []
p merge_sort([73])                   # => [73]
p merge_sort([1, 2, 3, 4, 5])       # => [1, 2, 3, 4, 5]
p merge_sort([3, 2, 1, 13, 8, 5, 0, 1])  # => [0, 1, 1, 2, 3, 5, 8, 13]
p merge_sort([105, 79, 100, 110])   # => [79, 100, 105, 110]
