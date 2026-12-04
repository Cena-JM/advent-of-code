# frozen_string_literal: true

require_relative "../lib/year2026/day02"

RSpec.describe Year2026::Day02 do
  def distance(program)
    described_class.new(program).distance
  end

  describe "#distance" do
    {
      "obbvb" => 16,
      "roygbv" => 11,
      "vbgyor" => 30,
      "vvvvvv" => 35
    }.each do |program, expected|
      it "travels #{expected} for #{program}" do
        expect(distance(program)).to eq expected
      end
    end

    it "travels a full cycle of 6 when the target is the current colour" do
      expect(distance("r")).to eq 6
    end

    it "ignores surrounding whitespace such as a trailing newline" do
      expect(distance("  obbvb\n")).to eq 16
    end

    it "rejects characters that are not colours" do
      expect { distance("obxb") }.to raise_error(ArgumentError)
    end
  end
end

RSpec.describe Year2026::Day02, "#rearranged_distance" do
  def rearranged_distance(program)
    described_class.new(program).rearranged_distance
  end

  {
    "rybryb" => 32,
    "vrvbvg" => 33,
    "groovyyoyo" => 55,
    "roygbvroygbvroygbv" => 103
  }.each do |program, expected|
    it "travels #{expected} for #{program} after rearranging" do
      expect(rearranged_distance(program)).to eq expected
    end
  end

  it "keeps going round the same colour while it has any left" do
    expect(rearranged_distance("rrr")).to eq 18
  end

  it "falls back to the next-furthest colour once the best one runs out" do
    expect(rearranged_distance("rv")).to eq 11
  end
end
