require "../common.rb"
include Common

def build_factory(filename)
  IO.readlines(filename).map { |line| line.chomp.split("") }
end

def count_bales_part1(filename)
  factory = build_factory(filename)
  count_bales(factory)
end

def count_bales_part2(filename)
  factory = build_factory(filename)
  total = 0
  loop do
    this_total = count_bales(factory)
    break if this_total == 0
    total += this_total
  end
  total
end

def remove_old_bales(factory)
  0.upto(factory.length - 1) do |row|
    0.upto(factory[0].length - 1) do |col|
      factory[row][col] = "." if factory[row][col] == "x"
    end
  end
end

def count_bales(factory)
  count = 0
  remove_old_bales(factory)
  0.upto(factory.length - 1) do |row|
    0.upto(factory[0].length - 1) do |col|
      if factory[row][col] == "@" && accessible?(factory, row, col)
        count += 1
        factory[row][col] = "x"
      end
    end
  end
  count
end

def accessible?(factory, row, col)
  adjacents = 0
  [-1,0,1].each do |i|
    [-1,0,1].each do |j|
      next if (j == 0 && i == 0) || (i == -1 && row == 0) || (j == -1 && col == 0)
      adjacents += 1 if ["@","x"].include?(factory.dig(row + i,col + j))
    end
  end
  adjacents < 4
end

check(count_bales_part1("input-test.txt"),13)
puts count_bales_part1("input.txt")

check(count_bales_part2("input-test.txt"),43)
puts count_bales_part2("input.txt")