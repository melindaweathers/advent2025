require "../common.rb"
include Common

Eqn = Struct.new(:entries, :op) do
  def compute = entries.inject(op)
  def to_s = "Op: #{op}, Entries: #{entries.join(",")}"
end

def read_homework(filename)
  eqns = []
  vert = IO.readlines(filename).map { |line| line.strip.split(/\s+/) }
  0.upto(vert[0].length - 1) do |col|
    entries = []
    0.upto(vert.length - 2) do |row|
      entries << vert[row][col].to_i
    end
    eqns << Eqn.new(entries, vert[vert.length - 1][col].to_sym)
  end
  eqns
end

def sum_homework(filename)
  eqns = read_homework(filename)
  eqns.map{|eqn| eqn.compute}.sum
end

def read_homework_part2(filename)
  eqns = []
  nums = []
  vert = IO.readlines(filename).map {|line| line.chomp.split("")}
  (vert[0].length - 1).downto(0) do |col|
    num = ""
    0.upto(vert.length - 2) { |row| num += vert[row][col] }
    num = num.strip
    if num == ""
      eqns << Eqn.new(nums, vert[vert.length - 1][col+1].to_sym)
      nums = []
    else
      nums << num.to_i
    end
  end
  eqns << Eqn.new(nums, vert[vert.length - 1][0])
  eqns
end

def sum_homework_part2(filename)
  eqns = read_homework_part2(filename)
  eqns.map{|eqn| eqn.compute}.sum
end

read_homework("input-test.txt").each{|eqn| puts eqn}
check(sum_homework("input-test.txt"), 4277556)
puts sum_homework("input.txt")

read_homework_part2("input-test.txt").each{|eqn| puts eqn}
check(sum_homework_part2("input-test.txt"), 3263827)
puts sum_homework_part2("input.txt")
