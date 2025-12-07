require "../common.rb"
include Common

def ranges(filename)
  IO.read(filename).split(",").map do |range|
    range.split("-").map(&:to_i)
  end
end

def ids_in_range(range)
  next_id = range[0]
  total = 0
  loop do
    next_id = next_invalid_id(next_id, range[1])
    return total unless next_id
    total += next_id
    next_id += 1
  end
  total
end

def next_invalid_id(start, max)
  candidate = 0 
  start = 11 if start < 10
  start_str = start.to_s
  half = start_str[0..start_str.length / 2.0 - 1].to_i
  until candidate >= start do
    candidate = (half.to_s + half.to_s).to_i
    half = half + 1
  end

  candidate if candidate <= max
end

def total_for_file(filename)
  ranges(filename).map { |range| ids_in_range(range) }.sum
end

def is_invalid_part2(num)
  num_str = num.to_s
  1.upto(num_str.length / 2) do |len|
    return true if num_str[0..len - 1] * (num_str.length / len) == num_str
  end
  false
end

def next_invalid_id_part2(start, max)
  start = 11 if start < 10
  start.upto(max) do |num|
    return num if is_invalid_part2(num)
  end
  nil
end

def ids_in_range_part2(range)
  next_id = range[0]
  total = 0
  loop do
    next_id = next_invalid_id_part2(next_id, range[1])
    return total unless next_id
    total += next_id
    next_id += 1
  end
  total
end

def total_for_file_part2(filename)
  ranges(filename).map { |range| ids_in_range_part2(range) }.sum
end

check(ids_in_range([11,22]), 33)
check(ids_in_range([33,79]), 33+44+55+66+77)
check(ids_in_range([95,115]), 99)
check(ids_in_range([998,1012]), 1010)
check(ids_in_range([1188511880,1188511890]), 1188511885)
check(ids_in_range([222220,222224]), 222222)
check(ids_in_range([222222,222224]), 222222)
check(ids_in_range([1698522,1698528]), 0)
check(ids_in_range([446443,446449]), 446446)
check(ids_in_range([38593856,38593862]), 38593859)
check(ids_in_range([655624494, 655688785]), 0)
check(ids_in_range([3,21]), 11)

puts total_for_file('input-test.txt')
puts total_for_file('input.txt')

puts is_invalid_part2(121213)
check(ids_in_range_part2([11,22]), 33)
puts total_for_file_part2('input-test.txt')
puts total_for_file_part2('input.txt')
