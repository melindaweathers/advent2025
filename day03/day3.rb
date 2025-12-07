require "../common.rb"
include Common

def largest_joltage(bank)
  largest = 0
  0.upto(bank.length - 2) do |i|
    (i+1).upto(bank.length - 1) do |j|
      largest = [(bank[i] + bank[j]).to_i, largest].max
    end
  end
  largest
end

def total_joltage(filename)
  IO.readlines(filename).map do |line|
    largest_joltage(line.chomp)
  end.sum
end

check(largest_joltage("987654321111111"),98)
check(largest_joltage("811111111111119"),89)
check(largest_joltage("234234234234278"),78)
check(largest_joltage("818181911112111"),92)

check(total_joltage("input-test.txt"),357)
puts total_joltage("input.txt")