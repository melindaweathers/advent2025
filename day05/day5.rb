require "../common.rb"
include Common

def gather_ingredients(filename)
  sections = File.read(filename).split("\n\n")
  ranges = sections[0].split("\n").map{|line| line.chomp.split("-").map(&:to_i)}
  ingredients = sections[1].split("\n").map(&:to_i)
  return ranges, ingredients
end

def count_fresh(filename)
  ranges, ingredients = gather_ingredients(filename)
  fresh = 0
  ingredients.each do |ingredient|
    fresh += 1 if ranges.any?{|range| ingredient >= range[0] && ingredient <= range[1]}
  end
  fresh
end

def shorten_range(min, max, used_ranges)
  new_ranges = [[min, max]]
  used_ranges.each do |prev_min, prev_max|
    these_ranges = new_ranges
    new_ranges = []
    these_ranges.each do |min, max|
      # this range is negated
      if prev_min <= min && prev_max >= max
        min = max = nil
      # chunk out of the middle
      elsif prev_min.between?(min, max) && prev_max.between?(min, max)
        new_ranges << [min, prev_min - 1]
        new_ranges << [prev_max + 1, max]
      elsif prev_min <= min && prev_max.between?(min, max)
        new_ranges << [prev_max + 1, max]
      elsif prev_max >= max && prev_min.between?(min, max)
        new_ranges << [min, prev_min - 1]
      else
        new_ranges << [min, max]
      end
    end
  end
  new_ranges
end

def count_all_fresh(filename)
  ranges, _ = gather_ingredients(filename)
  used_ranges = []
  count = 0
  0.upto(ranges.length - 1) do |i|
    these_ranges = shorten_range(ranges[i][0], ranges[i][1], used_ranges)
    these_ranges.each{|min, max| count += max - min + 1}
    used_ranges += these_ranges
  end
  count
end

# The ingredient IDs that these ranges consider to be fresh are 3, 4, 5, 10, 11,
# 12, 13, 14, 15, 16, 17, 18, 19, and 20. So, in this example, the fresh
# ingredient ID ranges consider a total of 14 ingredient IDs to be fresh.

check(count_fresh("input-test.txt"),3)
puts count_fresh("input.txt")

check(count_all_fresh("input-test.txt"), 14)
puts shorten_range(1,100,[[2,3]])
puts shorten_range(1,100,[[2,3],[3,4]])
puts count_all_fresh("input.txt")