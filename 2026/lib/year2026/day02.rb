module Year2026
  class Day02
    attr_reader :program

    COLOURS = %w[r o y g b v].freeze
    INPUTS_DIR = File.expand_path("../../inputs", __dir__)

    def self.from_file(name = "day02.txt")
      File.read(File.join(INPUTS_DIR, name)).strip
    end

    def initialize(prog)
      @program = prog.strip.chars
      raise ArgumentError, "Invalid colour in program" unless program.all? { |c| COLOURS.include?(c) }
    end

    def distance(program = self.program)
      total_distance = 0
      current_colour_index = 0

      program.each do |target_colour|
        target_index = COLOURS.index(target_colour)

        if target_index > current_colour_index
          total_distance += target_index - current_colour_index
        else
          sub_distance = COLOURS.size - current_colour_index
          total_distance += sub_distance + target_index
        end

        current_colour_index = target_index
      end

      total_distance
    end

    def rearranged_distance
      colour_counts = program.tally
      rearranged_program = []

      if program.include?("r")
        rearranged_program.concat(("r" * colour_counts["r"]).chars)
        colour_counts.delete("r")
      end

      sorted_remaining_colours = COLOURS & colour_counts.keys

      sorted_remaining_colours.reverse_each do |colour|
        rearranged_program.concat((colour * colour_counts[colour]).chars)
      end

      distance(rearranged_program)
    end
  end
end

if $PROGRAM_NAME == __FILE__
  program = Year2026::Day02.from_file
  puts "Distance travelled: #{Year2026::Day02.new(program).distance}"
  puts "Rearranged distance: #{Year2026::Day02.new(program).rearranged_distance}"
end