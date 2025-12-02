# frozen_string_literal: true

module Rung
  class Glossary
    attr_reader :terms, :path

    def initialize(path)
      @path = path
      @terms = {}
      load_glossary if File.exist?(path)
    end

    def self.load(path)
      new(path)
    end

    def add_term(term, definition)
      @terms[term.downcase] = { term: term, definition: definition }
    end

    def get_term(term)
      @terms[term.downcase]
    end

    def defined?(term)
      @terms.key?(term.downcase)
    end

    def to_markdown
      lines = ["# Glossary", ""]
      lines << "| Term | Definition |"
      lines << "|---|---|"
      
      @terms.sort.each do |_, data|
        lines << "| **#{data[:term]}** | #{data[:definition]} |"
      end
      
      lines.join("\n") + "\n"
    end

    private

    def load_glossary
      content = File.read(@path)
      
      # Parse markdown table
      in_table = false
      content.each_line do |line|
        line = line.strip
        
        # Skip header and separator rows
        next if line.start_with?("| Term |") || line.start_with?("|---|")
        
        # Detect table rows
        if line.start_with?("|") && line.end_with?("|")
          in_table = true
          parts = line.split("|").map(&:strip).reject(&:empty?)
          
          next if parts.length < 2
          
          term = parts[0].gsub(/\*\*/, "").strip
          definition = parts[1].strip
          
          add_term(term, definition) unless term.empty?
        elsif in_table
          break
        end
      end
    end
  end
end
