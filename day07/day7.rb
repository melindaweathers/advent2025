require "../common.rb"
include Common

def count_splits(filename)
  beams = Set.new
  splits = 0
  IO.readlines(filename).each do |line|
    this_line = line.split("")
    if beams.length == 0
      beams = Set[this_line.index("S")]
    else
      new_beams = Set.new
      beams.each do |idx|
        if this_line[idx] == "^"
          new_beams.add(idx-1)
          new_beams.add(idx+1)
          splits += 1
        else
          new_beams.add(idx)
        end
      end
      beams = new_beams
    end
  end
  splits
end

def count_quantum_splits(filename)
  beams = Hash.new(0)
  IO.readlines(filename).each do |line|
    this_line = line.split("")
    if beams.length == 0
      beams[this_line.index("S")] = 1
    else
      new_beams = Hash.new(0)
      beams.each do |idx, val|
        if this_line[idx] == "^"
          new_beams[idx - 1] += val
          new_beams[idx + 1] += val
        else
          new_beams[idx] += val
        end
      end
      beams = new_beams
    end
  end
  beams.values.sum
end

check(count_splits("input-test.txt"), 21)
puts count_splits("input.txt")

check(count_quantum_splits("input-test.txt"), 40)
puts count_quantum_splits("input.txt")