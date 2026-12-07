# frozen_string_literal: true

require_relative "../lib/year2026/day03"

puzzle_examples = {
  %w[#...# ..... ..... ..... #...#] => 1,
  %w[.#..# ..... ..... .#..# .....] => 1,
  %w[..... ..... .##.. .##.. .....] => 1,
  %w[#.### .##.# ##.## .#.#. .##.#] => 1,
  %w[.##.. .##.# ..... #.##. ..##.] => 2,
  %w[#.#.# ..... #.#.# ..... #.#.#] => 5
}

RSpec.describe Year2026::Day03, "#square_count" do
  def square_count(*rows)
    described_class.new(rows.join("\n")).square_count
  end

  puzzle_examples.each do |rows, expected|
    it "finds #{expected} in #{rows.join('/')}" do
      expect(square_count(*rows)).to eq expected
    end
  end

  it "does not count rectangles that are not square" do
    expect(square_count("#..#", "#..#")).to eq 0
  end

  it "does not count squares tilted at 45 degrees" do
    expect(square_count(".#.", "#.#", ".#.")).to eq 0
  end

  it "finds nothing in a map with no trees" do
    expect(square_count("...", "...", "...")).to eq 0
  end

  it "ignores a trailing newline in the input" do
    expect(described_class.new("##\n##\n").square_count).to eq 1
  end
end

rotated_examples = {
  %w[#...# ..... ..... ..... #...#] => 1,
  %w[.#... ....# ..... #.... ...#.] => 1,
  %w[..#.. ..... #...# ..... ..#..] => 1,
  %w[#.### .##.# ##.## .#.#. .##.#] => 5
}

RSpec.describe Year2026::Day03, "#rotated_square_count" do
  def rotated_square_count(*rows)
    described_class.new(rows.join("\n")).rotated_square_count
  end

  rotated_examples.each do |rows, expected|
    it "finds #{expected} in #{rows.join('/')}" do
      expect(rotated_square_count(*rows)).to eq expected
    end
  end

  it "counts a square tilted at 45 degrees" do
    expect(rotated_square_count(".#.", "#.#", ".#.")).to eq 1
  end

  it "still counts grid-aligned squares" do
    expect(rotated_square_count("##", "##")).to eq 1
  end

  it "does not count a rhombus whose sides are equal but corners are not right angles" do
    expect(rotated_square_count("#....#...", ".........", ".........", ".........", "...#....#")).to eq 0
  end

  it "finds nothing in a map with no trees" do
    expect(rotated_square_count("...", "...", "...")).to eq 0
  end
end
