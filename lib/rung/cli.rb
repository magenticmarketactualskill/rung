# frozen_string_literal: true

require "thor"
require "fileutils"

module Rung
  class CLI < Thor
    desc "version", "Display the Rung version"
    def version
      puts "Rung version #{Rung::VERSION}"
    end

    desc "init", "Initialize a new Rung project structure"
    method_option :project_root, type: :string, default: Dir.pwd, desc: "Project root directory"
    def init
      project_root = options[:project_root]
      rung_path = File.join(project_root, ".kiro/steering/rung")
      
      if Dir.exist?(rung_path)
        puts "Rung directory already exists at #{rung_path}"
        return
      end

      # Create directory structure
      FileUtils.mkdir_p(rung_path)
      FileUtils.mkdir_p(File.join(rung_path, "processes"))

      # Create glossary template
      glossary_path = File.join(rung_path, "glossary.md")
      File.write(glossary_path, glossary_template)
      puts "Created #{glossary_path}"

      # Create project template
      project_path = File.join(rung_path, "project.md")
      File.write(project_path, project_template)
      puts "Created #{project_path}"

      # Create RACI template
      raci_path = File.join(rung_path, "raci.md")
      File.write(raci_path, raci_template)
      puts "Created #{raci_path}"

      # Create sample process
      process_path = File.join(rung_path, "processes/01_sample_process.md")
      File.write(process_path, process_template)
      puts "Created #{process_path}"

      puts ""
      puts "✓ Rung project initialized successfully!"
      puts ""
      puts "Next steps:"
      puts "  1. Edit .kiro/steering/rung/glossary.md to define your terms"
      puts "  2. Edit .kiro/steering/rung/project.md to describe your project"
      puts "  3. Add processes to .kiro/steering/rung/processes/"
      puts "  4. Edit .kiro/steering/rung/raci.md to assign responsibilities"
      puts "  5. Run 'rung validate' to check your configuration"
    end

    desc "validate", "Validate the Rung project structure and content"
    method_option :project_root, type: :string, default: Dir.pwd, desc: "Project root directory"
    def validate
      project_root = options[:project_root]
      rung_path = File.join(project_root, ".kiro/steering/rung")

      validator = Validator.new(rung_path)
      validator.validate

      puts validator.report
      
      exit(1) unless validator.valid?
    end

    desc "report", "Generate a project summary report"
    method_option :project_root, type: :string, default: Dir.pwd, desc: "Project root directory"
    method_option :output, type: :string, desc: "Output file path"
    def report
      project_root = options[:project_root]
      rung_path = File.join(project_root, ".kiro/steering/rung")

      unless Dir.exist?(rung_path)
        puts "Error: Rung directory not found at #{rung_path}"
        puts "Run 'rung init' first to initialize a Rung project."
        exit(1)
      end

      reporter = Reporter.new(rung_path)
      report_content = reporter.generate

      if options[:output]
        File.write(options[:output], report_content)
        puts "Report written to #{options[:output]}"
      else
        puts report_content
      end
    end

    private

    def glossary_template
      <<~MARKDOWN
        # Glossary

        | Term | Definition |
        |---|---|
        | **Project** | A temporary endeavor undertaken to create a unique product, service, or result. |
        | **Process** | A series of actions or steps taken in order to achieve a particular end. |
        | **Task** | A single unit of work. |
        | **Deliverable** | A tangible or intangible good or service produced as a result of a project. |
        | **Stakeholder** | An individual, group, or organization that may affect, be affected by, or perceive itself to be affected by a decision, activity, or outcome of a project. |
      MARKDOWN
    end

    def project_template
      <<~MARKDOWN
        # Project: [Your Project Name]

        **Goal:** [A concise statement of the project's goal]

        **Scope:**

        *   [List of in-scope items]
        *   [Add more items as needed]

        **Out of Scope:**

        *   [List of out-of-scope items]
        *   [Add more items as needed]

        **Stakeholders:**

        *   [List of key stakeholders]
        *   [Add more stakeholders as needed]
      MARKDOWN
    end

    def raci_template
      <<~MARKDOWN
        # RACI Matrix

        | Task/Deliverable | Project Manager | Developer | Designer | Stakeholder |
        |---|---|---|---|---|
        | **Project Initiation** | A | R | C | I |
        | **Requirements Gathering** | R | C | C | A |
        | **Design** | C | I | R | A |
        | **Development** | C | R | I | I |
        | **Testing** | R | R | C | I |
        | **Deployment** | A | R | I | I |

        **Roles:**

        *   **R:** Responsible
        *   **A:** Accountable
        *   **C:** Consulted
        *   **I:** Informed
      MARKDOWN
    end

    def process_template
      <<~MARKDOWN
        # Process: Sample Process

        **Objective:** Demonstrate the structure of a process definition

        **Steps:**

        1.  **Step 1: Initial Task**
            *   **Description:** Describe what happens in this step
            *   **Inputs:** What is needed to start this step
            *   **Outputs:** What is produced by this step
        2.  **Step 2: Follow-up Task**
            *   **Description:** Describe what happens in this step
            *   **Inputs:** What is needed to start this step
            *   **Outputs:** What is produced by this step
        3.  **Step 3: Final Task**
            *   **Description:** Describe what happens in this step
            *   **Inputs:** What is needed to start this step
            *   **Outputs:** What is produced by this step
      MARKDOWN
    end
  end
end
