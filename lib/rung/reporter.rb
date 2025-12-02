# frozen_string_literal: true

module Rung
  class Reporter
    def initialize(rung_root)
      @rung_root = rung_root
    end

    def generate
      lines = []
      
      # Load all components
      project = Project.load(@rung_root)
      glossary = Glossary.load(File.join(@rung_root, "glossary.md"))
      processes = Process.load_all(@rung_root)
      raci = Raci.load(@rung_root)

      # Generate report header
      lines << "# Project Report: #{project.name}"
      lines << ""
      lines << "**Generated:** #{Time.now.strftime('%Y-%m-%d %H:%M:%S')}"
      lines << ""
      
      # Project overview
      lines << "## Project Overview"
      lines << ""
      lines << "**Goal:** #{project.goal}"
      lines << ""
      
      # Statistics
      lines << "## Statistics"
      lines << ""
      lines << "| Metric | Count |"
      lines << "|---|---|"
      lines << "| Glossary Terms | #{glossary.terms.length} |"
      lines << "| Processes | #{processes.length} |"
      lines << "| Total Process Steps | #{processes.sum { |p| p.steps.length }} |"
      lines << "| RACI Tasks | #{raci.tasks.length} |"
      lines << "| RACI Roles | #{raci.roles.length} |"
      lines << ""
      
      # Processes summary
      lines << "## Processes"
      lines << ""
      processes.each do |process|
        lines << "### #{process.name}"
        lines << ""
        lines << "**Objective:** #{process.objective}"
        lines << ""
        lines << "**Steps:** #{process.steps.length}"
        lines << ""
      end
      
      # RACI summary
      lines << "## RACI Summary"
      lines << ""
      
      raci.roles.each do |role|
        responsible_tasks = raci.tasks.select { |task| raci.responsible_for(task).include?(role) }
        accountable_tasks = raci.tasks.select { |task| raci.accountable_for(task).include?(role) }
        
        lines << "### #{role}"
        lines << ""
        lines << "**Responsible for:** #{responsible_tasks.length} task(s)"
        lines << ""
        lines << "**Accountable for:** #{accountable_tasks.length} task(s)"
        lines << ""
      end
      
      lines.join("\n")
    end

    def print_summary
      puts generate
    end
  end
end
