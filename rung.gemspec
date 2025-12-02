# frozen_string_literal: true

require_relative "lib/rung/version"

Gem::Specification.new do |spec|
  spec.name = "rung"
  spec.version = Rung::VERSION
  spec.authors = ["Manus AI"]
  spec.email = ["dev@manus.im"]

  spec.summary = "Standards-based project management layer for git_steering"
  spec.description = "Rung provides a structured way to define and manage projects, processes, and responsibilities using Business Process Modeling (BPM) and Responsibility Assignment Matrix (RACI) concepts. Designed to work with git_steering for AI-friendly project management."
  spec.homepage = "https://github.com/magenticmarketactualskill/rung"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 3.3.0"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = spec.homepage
  spec.metadata["changelog_uri"] = "#{spec.homepage}/blob/main/CHANGELOG.md"

  # Specify which files should be added to the gem when it is released.
  spec.files = Dir.chdir(__dir__) do
    `git ls-files -z`.split("\x0").reject do |f|
      (File.expand_path(f) == __FILE__) ||
        f.start_with?(*%w[bin/ test/ spec/ features/ .git .github appveyor Gemfile])
    end
  end
  spec.bindir = "exe"
  spec.executables = spec.files.grep(%r{\Aexe/}) { |f| File.basename(f) }
  spec.require_paths = ["lib"]

  # Runtime dependencies
  spec.add_dependency "thor", "~> 1.3"

  # Development dependencies
  spec.add_development_dependency "rspec", "~> 3.13"
  spec.add_development_dependency "cucumber", "~> 9.2"
  spec.add_development_dependency "rake", "~> 13.0"
end
