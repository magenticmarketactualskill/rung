# frozen_string_literal: true

require "spec_helper"
require "tempfile"

RSpec.describe Rung::Raci do
  describe "#assign" do
    it "assigns a role to a task" do
      raci = Rung::Raci.new("/tmp/nonexistent.md")
      raci.assign("Development", "Developer", "R")

      expect(raci.get_assignment("Development", "Developer")).to eq("R")
    end

    it "raises an error for invalid assignments" do
      raci = Rung::Raci.new("/tmp/nonexistent.md")

      expect {
        raci.assign("Development", "Developer", "X")
      }.to raise_error(Rung::Error, /Invalid assignment/)
    end
  end

  describe "#responsible_for" do
    it "returns roles responsible for a task" do
      raci = Rung::Raci.new("/tmp/nonexistent.md")
      raci.assign("Development", "Developer", "R")
      raci.assign("Development", "Designer", "C")

      expect(raci.responsible_for("Development")).to eq(["Developer"])
    end
  end

  describe "#accountable_for" do
    it "returns roles accountable for a task" do
      raci = Rung::Raci.new("/tmp/nonexistent.md")
      raci.assign("Development", "Project Manager", "A")
      raci.assign("Development", "Developer", "R")

      expect(raci.accountable_for("Development")).to eq(["Project Manager"])
    end
  end

  describe "#to_markdown" do
    it "generates markdown output" do
      raci = Rung::Raci.new("/tmp/nonexistent.md")
      raci.assign("Development", "Developer", "R")
      raci.assign("Development", "Manager", "A")

      markdown = raci.to_markdown

      expect(markdown).to include("# RACI Matrix")
      expect(markdown).to include("**Development**")
      expect(markdown).to include("**R:** Responsible")
    end
  end
end
