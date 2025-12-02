# frozen_string_literal: true

Given("I am in an empty project directory") do
  @project_dir = Dir.mktmpdir
  Dir.chdir(@project_dir)
end

When("I run {string}") do |command|
  @output = `#{File.expand_path("../../exe/rung", __dir__)} #{command.sub("rung ", "")} 2>&1`
  @exit_status = $?.exitstatus
end

Then("the Rung directory structure should be created") do
  expect(Dir.exist?(File.join(@project_dir, ".kiro/steering/rung"))).to be true
  expect(Dir.exist?(File.join(@project_dir, ".kiro/steering/rung/processes"))).to be true
end

Then("the glossary template should exist") do
  glossary_path = File.join(@project_dir, ".kiro/steering/rung/glossary.md")
  expect(File.exist?(glossary_path)).to be true
  expect(File.read(glossary_path)).to include("# Glossary")
end

Then("the project template should exist") do
  project_path = File.join(@project_dir, ".kiro/steering/rung/project.md")
  expect(File.exist?(project_path)).to be true
  expect(File.read(project_path)).to include("# Project:")
end

Then("the RACI template should exist") do
  raci_path = File.join(@project_dir, ".kiro/steering/rung/raci.md")
  expect(File.exist?(raci_path)).to be true
  expect(File.read(raci_path)).to include("# RACI Matrix")
end

Then("a sample process should exist") do
  process_path = File.join(@project_dir, ".kiro/steering/rung/processes/01_sample_process.md")
  expect(File.exist?(process_path)).to be true
  expect(File.read(process_path)).to include("# Process:")
end

at_exit do
  FileUtils.rm_rf(@project_dir) if @project_dir && Dir.exist?(@project_dir)
end
