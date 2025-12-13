require "../common.rb"
include Common

Point = Struct.new(:x, :y, :z) do
  def to_s = "#{x},#{y},#{z}"
end
Leg = Struct.new(:pointa, :pointb, :distance) do
  def to_s = "#{pointa} -> #{pointb} (#{distance})"
end

def build_graph(filename)
  points = []
  legs = []
  IO.readlines(filename).each do |line|
    x, y, z = line.chomp.split(",").map(&:to_i)
    new_point = Point.new(x, y, z)
    points.each do |point|
      dist = (point.x - new_point.x)**2 + (point.y - new_point.y)**2 + (point.z - new_point.z)**2
      legs << Leg.new(point, new_point, dist)
    end
    points << new_point
  end
  legs.sort_by{|leg| leg.distance}
end

def existing_circuit(circuits, point)
  circuits.select{|circuit| circuit.include?(point) }.first
end

def add_connection(circuits, leg)
  circuit_a = existing_circuit(circuits, leg.pointa)
  circuit_b = existing_circuit(circuits, leg.pointb)
  # Neither is in a circuit. Create a new one.
  if !circuit_a && !circuit_b
    circuits << Set[leg.pointa, leg.pointb]
  # Both in different circuits. Combine circuits
  elsif circuit_a && circuit_b && circuit_a != circuit_b
    circuits = circuits.reject{|circuit| circuit == circuit_a || circuit == circuit_b}
    circuits << (circuit_a | circuit_b)
  # One is in a circuit, not the other. Add the other.
  elsif circuit_a && !circuit_b
    circuit_a.add(leg.pointb)
  elsif circuit_b && !circuit_a
    circuit_b.add(leg.pointa)
  end
  circuits
end

def count_top_circuits(filename, max_legs)
  circuits = []
  connections = build_graph(filename).first(max_legs)
  connections.each { |leg| circuits = add_connection(circuits, leg) }
  top = circuits.sort_by{|circuit| -1*circuit.length}.first(3)
  top.map{|circuit| circuit.length}.inject(:*)
end

# graph = build_graph("input-test.txt")
# graph.first(10).each{|leg| puts leg}

def do_part_two(filename, len)
  circuits = []
  connections = build_graph(filename)
  connections.each do |leg|
    circuits = add_connection(circuits, leg)
    return leg.pointa.x * leg.pointb.x if circuits.first.length == len
  end
end

check(count_top_circuits("input-test.txt", 10), 40)
puts count_top_circuits("input.txt", 1000)

check(do_part_two("input-test.txt", 20), 25272)
puts do_part_two("input.txt", 1000)