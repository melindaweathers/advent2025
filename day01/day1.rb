require "../common.rb"
include Common

def rotate(start, instruction)
  (start + num(instruction)) % 100
end

def sign(instruction) = instruction[0] == "L" ? -1 : 1

def num(instruction) = sign(instruction) * instruction[1..].to_i

def land_at_zeroes(filename)
  val = 50
  zeroes = 0
  IO.readlines(filename).each do |line|
    val = rotate(val, line.chomp)
    zeroes += 1 if val == 0
  end
  zeroes
end

def rotate_count_zeroes(start, instruction)
  inc = num(instruction)
  raw = start + inc
  zeroes = if start == 0 || inc >= 0
    raw.abs / 100
  elsif raw > 0
    0
  else
    1 + raw.abs / 100
  end
  return raw % 100, zeroes
end

def pass_by_zeroes(filename)
  val = 50
  zeroes = 0

  IO.readlines(filename).each do |line|
    val, z = rotate_count_zeroes(val, line.chomp)
    zeroes += z
  end
  zeroes
end

check(rotate(rotate(11, 'R8'),'L19'),0)
check(rotate(0, 'L1'),99)
check(rotate(99, 'R1'),0)

check(land_at_zeroes('input-test.txt'), 3)
puts land_at_zeroes('input.txt')

puts rotate_count_zeroes(0, 'L5')
check(pass_by_zeroes('input-test.txt'), 6)
puts pass_by_zeroes('input.txt'), 5815