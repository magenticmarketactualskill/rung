# Rung: Standards-Based Project Management for Ruby

[![Gem Version](https://badge.fury.io/rb/rung.svg)](https://badge.fury.io/rb/rung)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

**Rung** is a Ruby gem that provides a standards-based project management layer for your projects. It is designed to be used in conjunction with the [git_steering](https://github.com/magenticmarketactualskill/git_steering) gem, enabling you to manage and share project management artifacts in a structured, AI-friendly, and Git-native way.

Rung helps you define your project, processes, and responsibilities using simple Markdown files, incorporating concepts from **Business Process Modeling (BPM)** and the **Responsibility Assignment Matrix (RACI)**. By focusing on a central **Glossary** and adhering to **DRY (Don't Repeat Yourself)** principles, Rung ensures consistency and clarity in your project documentation.

## Core Concepts

Rung is built on two key project management standards:

*   **Business Process Modeling (BPM):** Rung provides a simplified, Markdown-based approach to defining your project's processes, inspired by BPMN. This allows you to clearly document the steps, inputs, and outputs of your project's workflows.
*   **Responsibility Assignment Matrix (RACI):** Rung includes a RACI matrix template to help you define the roles and responsibilities of your project's stakeholders. This ensures that everyone knows who is **R**esponsible, **A**ccountable, **C**onsulted, and **I**nformed for each task or deliverable.

## Features

*   **Standards-Based:** Incorporates BPM and RACI concepts for structured project management.
*   **DRY-Focused:** A central glossary ensures consistent terminology across your project.
*   **AI-Friendly:** The structured Markdown files are designed to be easily parsed and understood by AI assistants like Kiro.
*   **Git-Native:** Integrates seamlessly with `git_steering` to manage and share project artifacts.
*   **Command-Line Interface:** A simple CLI for initializing, validating, and reporting on your project.
*   **Ruby API:** Programmatic access to your project's data for integration with other tools.

## Installation

Add this line to your application's Gemfile:

```ruby
gem 'rung'
```

And then execute:

```bash
$ bundle install
```

Or install it yourself as:

```bash
$ gem install rung
```

## Usage

Rung provides a command-line interface (CLI) to help you manage your project.

### 1. Initialize a Rung Project

To get started, navigate to your project's root directory and run the `init` command:

```bash
$ rung init
```

This will create a `.kiro/steering/rung` directory in your project with the following structure:

```
.kiro/
└── steering/
    └── rung/
        ├── glossary.md
        ├── project.md
        ├── processes/
        │   └── 01_sample_process.md
        └── raci.md
```

These files are pre-populated with templates to help you get started.

### 2. Define Your Project

Edit the generated Markdown files to define your project:

*   **`glossary.md`:** Define the key terms used in your project to ensure a shared understanding.
*   **`project.md`:** Provide a high-level overview of your project, including its goal, scope, and stakeholders.
*   **`processes/`:** Create Markdown files in this directory to describe your project's processes. Each file should represent a single process and its steps.
*   **`raci.md`:** Define the RACI matrix for your project, assigning roles and responsibilities for each task or deliverable.

### 3. Validate Your Project

Once you've defined your project, you can validate it to ensure that it adheres to the Rung structure and standards:

```bash
$ rung validate
```

This command will check for missing files, empty fields, and inconsistencies in your RACI matrix.

### 4. Generate a Project Report

You can generate a project summary report from your Rung files:

```bash
$ rung report
```

This will output a Markdown report to the console. You can also save the report to a file:

```bash
$ rung report --output project_report.md
```

## Ruby API

Rung also provides a Ruby API for programmatic access to your project's data.

```ruby
require 'rung'

# Configure the project root if not in the current directory
Rung.configure do |config|
  config.project_root = '/path/to/your/project'
end

# Load the project
project = Rung::Project.load(Rung.configuration.full_rung_path)

puts "Project Name: #{project.name}"
puts "Project Goal: #{project.goal}"

# Load processes
processes = Rung::Process.load_all(Rung.configuration.full_rung_path)

processes.each do |process|
  puts "Process: #{process.name}"
end

# Load the RACI matrix
raci = Rung::Raci.load(Rung.configuration.full_rung_path)

puts "RACI Tasks: #{raci.tasks.join(', ')}"
```

## Integration with git_steering

Rung is designed to work seamlessly with `git_steering`. When you include the `rung` gem in your project, `git_steering` will automatically create symlinks to the `.kiro/steering/rung` directory, making your project management artifacts available to AI assistants and other tools.

## Contributing

Bug reports and pull requests are welcome on GitHub at [https://github.com/magenticmarketactualskill/rung](https://github.com/magenticmarketactualskill/rung).

## License

The gem is available as open source under the terms of the [MIT License](https://opensource.org/licenses/MIT).
