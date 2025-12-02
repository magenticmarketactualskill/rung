# frozen_string_literal: true

module Rung
  class Validator
    attr_reader :errors, :warnings

    def initialize(rung_root)
      @rung_root = rung_root
      @errors = []
      @warnings = []
    end

    def validate
      @errors = []
      @warnings = []

      validate_structure
      validate_glossary
      validate_project
      validate_processes
      validate_raci

      valid?
    end

    def valid?
      @errors.empty?
    end

    def report
      lines = []
      
      if valid?
        lines << "✓ Validation passed"
      else
        lines << "✗ Validation failed with #{@errors.length} error(s)"
      end
      
      unless @errors.empty?
        lines << ""
        lines << "Errors:"
        @errors.each { |error| lines << "  - #{error}" }
      end
      
      unless @warnings.empty?
        lines << ""
        lines << "Warnings:"
        @warnings.each { |warning| lines << "  - #{warning}" }
      end
      
      lines.join("\n")
    end

    private

    def validate_structure
      unless Dir.exist?(@rung_root)
        @errors << "Rung directory not found: #{@rung_root}"
        return
      end

      required_files = ["glossary.md", "project.md", "raci.md"]
      required_files.each do |file|
        path = File.join(@rung_root, file)
        @errors << "Required file missing: #{file}" unless File.exist?(path)
      end

      processes_dir = File.join(@rung_root, "processes")
      unless Dir.exist?(processes_dir)
        @warnings << "Processes directory not found"
      end
    end

    def validate_glossary
      glossary_path = File.join(@rung_root, "glossary.md")
      return unless File.exist?(glossary_path)

      glossary = Glossary.load(glossary_path)
      
      if glossary.terms.empty?
        @warnings << "Glossary is empty"
      end
    end

    def validate_project
      project_path = File.join(@rung_root, "project.md")
      return unless File.exist?(project_path)

      project = Project.load(@rung_root)
      
      @errors << "Project name is missing" if project.name.empty?
      @errors << "Project goal is missing" if project.goal.empty?
      @warnings << "Project scope is empty" if project.scope.empty?
    end

    def validate_processes
      processes = Process.load_all(@rung_root)
      
      if processes.empty?
        @warnings << "No processes defined"
        return
      end

      processes.each do |process|
        @errors << "Process '#{process.name}' has no objective" if process.objective.empty?
        @errors << "Process '#{process.name}' has no steps" if process.steps.empty?
      end
    end

    def validate_raci
      raci_path = File.join(@rung_root, "raci.md")
      return unless File.exist?(raci_path)

      raci = Raci.load(@rung_root)
      
      if raci.tasks.empty?
        @warnings << "RACI matrix has no tasks"
        return
      end

      # Validate that each task has exactly one Accountable
      raci.tasks.each do |task|
        accountable = raci.accountable_for(task)
        
        if accountable.empty?
          @errors << "Task '#{task}' has no Accountable role"
        elsif accountable.length > 1
          @errors << "Task '#{task}' has multiple Accountable roles: #{accountable.join(', ')}"
        end

        # Validate that each task has at least one Responsible
        responsible = raci.responsible_for(task)
        if responsible.empty?
          @warnings << "Task '#{task}' has no Responsible role"
        end
      end
    end
  end
end
