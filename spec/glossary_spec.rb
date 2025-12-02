# frozen_string_literal: true

require "spec_helper"
require "tempfile"

RSpec.describe Rung::Glossary do
  let(:glossary_content) do
    <<~MARKDOWN
      # Glossary

      | Term | Definition |
      |---|---|
      | **Project** | A temporary endeavor. |
      | **Process** | A series of actions. |
    MARKDOWN
  end

  describe "#load" do
    it "loads terms from a markdown file" do
      Tempfile.create(["glossary", ".md"]) do |file|
        file.write(glossary_content)
        file.rewind

        glossary = Rung::Glossary.load(file.path)

        expect(glossary.terms.length).to eq(2)
        expect(glossary.defined?("Project")).to be true
        expect(glossary.defined?("Process")).to be true
      end
    end
  end

  describe "#add_term" do
    it "adds a new term to the glossary" do
      glossary = Rung::Glossary.new("/tmp/nonexistent.md")
      glossary.add_term("Task", "A unit of work")

      expect(glossary.defined?("Task")).to be true
      expect(glossary.get_term("Task")[:definition]).to eq("A unit of work")
    end
  end

  describe "#to_markdown" do
    it "generates markdown output" do
      glossary = Rung::Glossary.new("/tmp/nonexistent.md")
      glossary.add_term("Project", "A temporary endeavor")

      markdown = glossary.to_markdown

      expect(markdown).to include("# Glossary")
      expect(markdown).to include("| **Project** | A temporary endeavor |")
    end
  end
end
