require "../common.rb"
include Common

def largest_joltage(bank)
  largest_joltage_n(bank, 2)
  # largest = 0
  # 0.upto(bank.length - 2) do |i|
  #   (i+1).upto(bank.length - 1) do |j|
  #     largest = [(bank[i] + bank[j]).to_i, largest].max
  #   end
  # end
  # largest
end

def remove_largest_digit(bank, max)
  digit = bank[0..max].max
  idx = bank.index(digit)
  return bank[idx+1...], digit
end

def largest_joltage_n(bank, n)
  largest = ""
  arr = bank.split("").map(&:to_i)
  n.downto(1) do |remaining|
    arr, digit = remove_largest_digit(arr, arr.length - remaining)
    largest += digit.to_s
  end
  largest.to_i
end

def largest_joltage_part2(bank)
  largest_joltage_n(bank, 12)
end

def total_joltage(filename, func = :largest_joltage)
  IO.readlines(filename).map do |line|
    send(func, line.chomp)
  end.sum
end

check(largest_joltage("987654321111111"),98)
check(largest_joltage("811111111111119"),89)
check(largest_joltage("234234234234278"),78)
check(largest_joltage("818181911112111"),92)

check(total_joltage("input-test.txt"),357)
puts total_joltage("input.txt")

check(largest_joltage_part2("987654321111111"),987654321111)
check(largest_joltage_part2("811111111111119"),811111111119)
check(largest_joltage_part2("234234234234278"),434234234278)
check(largest_joltage_part2("818181911112111"),888911112111)

check(total_joltage("input-test.txt", :largest_joltage_part2),3121910778619)
puts total_joltage("input.txt", :largest_joltage_part2)
