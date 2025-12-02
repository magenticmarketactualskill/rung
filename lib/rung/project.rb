# frozen_string_literal: true

module Rung
  class Project
    attr_reader :name, :goal, :scope, :out_of_scope, :stakeholders, :path

    def initialize(path)
      @path = path
      @name = ""
      @goal = ""
      @scope = []
      @out_of_scope = []
      @stakeholders = []
      load_project if File.exist?(path)
    end

    def self.load(rung_root)
      project_path = File.join(rung_root, "project.md")
      new(project_path)
    end

    def to_markdown
      lines = ["# Project: #{@name}", ""]
      lines << "**Goal:** #{@goal}"
      lines << ""
      lines << "**Scope:**"
      lines << ""
      @scope.each { |item| lines << "*   #{item}" }
      lines << ""
      lines << "**Out of Scope:**"
      lines << ""
      @out_of_scope.each { |item| lines << "*   #{item}" }
      lines << ""
      lines << "**Stakeholders:**"
      lines << ""
      @stakeholders.each { |item| lines << "*   #{item}" }
      lines << ""
      
      lines.join("\n")
    end

    private

    def load_project
      content = File.read(@path)
      
      # Parse project name from header
      if content =~ /^# Project: (.+)$/
        @name = $1.strip
      end
      
      # Parse goal
      if content =~ /\*\*Goal:\*\* (.+)$/
        @goal = $1.strip
      end
      
      # Parse scope
      @scope = extract_list_items(content, "Scope")
      
      # Parse out of scope
      @out_of_scope = extract_list_items(content, "Out of Scope")
      
      # Parse stakeholders
      @stakeholders = extract_list_items(content, "Stakeholders")
    end

    def extract_list_items(content, section_name)
      items = []
      in_section = false
      
      content.each_line do |line|
        line = line.strip
        
        if line == "**#{section_name}:**"
          in_section = true
          next
        end
        
        if in_section
          if line.start_with?("*   ")
            items << line.sub(/^\*   /, "")
          elsif line.start_with?("**") && line.end_with?(":**")
            break
          end
        end
      end
      
      items
    end
  end
end
