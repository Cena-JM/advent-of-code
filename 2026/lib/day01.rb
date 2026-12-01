# frozen_string_literal: true

module Year2026
  class Day01
    INPUTS_DIR = File.expand_path("../inputs", __dir__)

    def self.from_file(name = "day01.txt")
      new(File.readlines(File.join(INPUTS_DIR, name), chomp: true))
    end

    def initialize(lines)
      @ids = lines.reject(&:empty?).map(&:to_i)
    end

    def part1
      most_common(3).inject(:*)
    end

    private

    attr_reader :ids

    def counts
      @counts ||= ids.tally
    end

    def most_common(count)
      counts.sort_by { |id, times| [-times, id] }
            .first(count)
            .map(&:first)
    end
  end
end

puts "Part 1: #{Year2026::Day01.from_file.part1}" if $PROGRAM_NAME == __FILE__
