# frozen_string_literal: true

module Rung
  class Process
    attr_reader :name, :objective, :steps, :path

    Step = Struct.new(:name, :description, :inputs, :outputs, keyword_init: true)

    def initialize(path)
      @path = path
      @name = ""
      @objective = ""
      @steps = []
      load_process if File.exist?(path)
    end

    def self.load(process_path)
      new(process_path)
    end

    def self.load_all(rung_root)
      processes_dir = File.join(rung_root, "processes")
      return [] unless Dir.exist?(processes_dir)

      Dir.glob(File.join(processes_dir, "*.md")).sort.map do |path|
        load(path)
      end
    end

    def to_markdown
      lines = ["# Process: #{@name}", ""]
      lines << "**Objective:** #{@objective}"
      lines << ""
      lines << "**Steps:**"
      lines << ""
      
      @steps.each_with_index do |step, index|
        lines << "#{index + 1}.  **#{step.name}**"
        lines << "    *   **Description:** #{step.description}"
        lines << "    *   **Inputs:** #{step.inputs}"
        lines << "    *   **Outputs:** #{step.outputs}"
      end
      
      lines << ""
      lines.join("\n")
    end

    private

    def load_process
      content = File.read(@path)
      
      # Parse process name from header
      if content =~ /^# Process: (.+)$/
        @name = $1.strip
      end
      
      # Parse objective
      if content =~ /\*\*Objective:\*\* (.+)$/
        @objective = $1.strip
      end
      
      # Parse steps
      current_step = nil
      in_steps = false
      
      content.each_line do |line|
        line = line.strip
        
        if line == "**Steps:**"
          in_steps = true
          next
        end
        
        next unless in_steps
        
        # Match step number and name
        if line =~ /^\d+\.\s+\*\*(.+)\*\*$/
          # Save previous step if exists
          @steps << current_step if current_step
          
          current_step = Step.new(
            name: $1.strip,
            description: "",
            inputs: "",
            outputs: ""
          )
        elsif current_step && line =~ /^\*\s+\*\*Description:\*\* (.+)$/
          current_step.description = $1.strip
        elsif current_step && line =~ /^\*\s+\*\*Inputs:\*\* (.+)$/
          current_step.inputs = $1.strip
        elsif current_step && line =~ /^\*\s+\*\*Outputs:\*\* (.+)$/
          current_step.outputs = $1.strip
        end
      end
      
      # Save last step
      @steps << current_step if current_step
    end
  end
end
