# frozen_string_literal: true

module Rung
  class Raci
    attr_reader :matrix, :roles, :tasks, :path

    VALID_ASSIGNMENTS = %w[R A C I].freeze

    def initialize(path)
      @path = path
      @matrix = {}
      @roles = []
      @tasks = []
      load_raci if File.exist?(path)
    end

    def self.load(rung_root)
      raci_path = File.join(rung_root, "raci.md")
      new(raci_path)
    end

    def assign(task, role, assignment)
      assignment = assignment.upcase
      raise Error, "Invalid assignment: #{assignment}" unless VALID_ASSIGNMENTS.include?(assignment)

      @matrix[task] ||= {}
      @matrix[task][role] = assignment
      
      @tasks << task unless @tasks.include?(task)
      @roles << role unless @roles.include?(role)
    end

    def get_assignment(task, role)
      @matrix.dig(task, role)
    end

    def responsible_for(task)
      return [] unless @matrix[task]
      @matrix[task].select { |_, v| v == "R" }.keys
    end

    def accountable_for(task)
      return [] unless @matrix[task]
      @matrix[task].select { |_, v| v == "A" }.keys
    end

    def to_markdown
      lines = ["# RACI Matrix", ""]
      
      # Build header row
      header = ["| Task/Deliverable"]
      @roles.each { |role| header << role }
      header << "|"
      lines << header.join(" | ")
      
      # Build separator row
      separator = ["|---"]
      @roles.each { separator << "---" }
      separator << "|"
      lines << separator.join("|")
      
      # Build data rows
      @tasks.each do |task|
        row = ["| **#{task}**"]
        @roles.each do |role|
          assignment = get_assignment(task, role) || ""
          row << assignment
        end
        row << "|"
        lines << row.join(" | ")
      end
      
      lines << ""
      lines << "**Roles:**"
      lines << ""
      lines << "*   **R:** Responsible"
      lines << "*   **A:** Accountable"
      lines << "*   **C:** Consulted"
      lines << "*   **I:** Informed"
      lines << ""
      
      lines.join("\n")
    end

    private

    def load_raci
      content = File.read(@path)
      
      # Parse markdown table
      in_table = false
      header_parsed = false
      
      content.each_line do |line|
        line = line.strip
        
        # Detect table start
        if line.start_with?("| Task/Deliverable")
          in_table = true
          # Parse roles from header
          parts = line.split("|").map(&:strip).reject(&:empty?)
          @roles = parts[1..-1] # Skip first column (Task/Deliverable)
          next
        end
        
        # Skip separator row
        next if line.start_with?("|---")
        
        # Parse data rows
        if in_table && line.start_with?("|") && line.end_with?("|")
          parts = line.split("|").map(&:strip).reject(&:empty?)
          
          # Check if we've reached the end of the table
          break if parts.length < 2
          
          task = parts[0].gsub(/\*\*/, "").strip
          
          # Skip if this is the roles legend
          break if task == "Roles:"
          
          @tasks << task
          @matrix[task] = {}
          
          parts[1..-1].each_with_index do |assignment, index|
            role = @roles[index]
            @matrix[task][role] = assignment.strip if role && !assignment.strip.empty?
          end
        elsif in_table && !line.start_with?("|")
          break
        end
      end
    end
  end
end
