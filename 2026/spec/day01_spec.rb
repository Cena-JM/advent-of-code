# frozen_string_literal: true

require_relative "../lib/day01"

RSpec.describe Year2026::Day01 do
  let(:example) { %w[57 57 55 57 76 78 57 45 43 78 43 76 43 78 57 45 57 76 43 43 76] }

  describe "#part1" do
    it "multiplies the three most common IDs" do
      expect(described_class.new(example).part1).to eq 186_276
    end
  end

  describe "#part2" do
    it "multiplies the three least common IDs" do
      expect(described_class.new(example).part2).to eq 193_050
    end
  end
end
