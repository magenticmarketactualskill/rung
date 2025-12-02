Feature: Initialize a Rung project
  As a project manager
  I want to initialize a Rung project structure
  So that I can start managing my project with standards-based practices

  Scenario: Initialize a new Rung project
    Given I am in an empty project directory
    When I run "rung init"
    Then the Rung directory structure should be created
    And the glossary template should exist
    And the project template should exist
    And the RACI template should exist
    And a sample process should exist
