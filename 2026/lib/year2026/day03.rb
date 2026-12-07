module Year2026
  class Day03
    attr_reader :map

    def self.from_file(name = "day03.txt")
      File.read(File.expand_path("../../inputs/#{name}", __dir__)).strip
    end

    def initialize(map)
      @map = map.strip.split("\n").map(&:chars)
    end

    def square_count
      count = 0

      map.each_with_index do |cells, row|
        cells.each_with_index do |cell, left|
          next unless cell == "#"

          (left + 1...cells.size).each do |right|
            next unless cells[right] == "#"

            side = right - left
            bottom = row + side
            next if bottom >= map.size

            count += 1 if map[bottom][left] == "#" && map[bottom][right] == "#"
          end
        end
      end

      count
    end

    def rotated_square_count
      trees = tree_positions

      found = trees.to_a.permutation(2).count do |(x1, y1), (x2, y2)|
        dx = x2 - x1
        dy = y2 - y1
        trees.include?([x1 - dy, y1 + dx]) && trees.include?([x2 - dy, y2 + dx])
      end

      found / 4
    end

    private

    def tree_positions
      trees = Set.new
      map.each_with_index do |cells, row|
        cells.each_with_index { |cell, col| trees << [col, row] if cell == "#" }
      end
      trees
    end
  end
end

if $PROGRAM_NAME == __FILE__
  day = Year2026::Day03.new(Year2026::Day03.from_file)
  puts "Squares found: #{day.square_count}"
  puts "Squares found, including rotated: #{day.rotated_square_count}"
end
