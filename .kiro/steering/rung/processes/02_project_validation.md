# Process: Project Validation

**Objective:** Validate the Rung project structure and content to ensure compliance with standards and identify potential issues.

**Steps:**

1.  **Validate Directory Structure**
    *   **Description:** Check that all required directories and files exist in the expected locations
    *   **Inputs:** Rung project root path (.kiro/steering/rung)
    *   **Outputs:** List of missing files or directories, if any
2.  **Validate Glossary**
    *   **Description:** Parse glossary.md and verify it contains valid term definitions in the expected format
    *   **Inputs:** glossary.md file
    *   **Outputs:** List of glossary validation errors or warnings
3.  **Validate Project Definition**
    *   **Description:** Parse project.md and verify all required fields (name, goal, scope) are present and non-empty
    *   **Inputs:** project.md file
    *   **Outputs:** List of project definition errors or warnings
4.  **Validate Processes**
    *   **Description:** Parse all process files in the processes directory and verify they have objectives and steps
    *   **Inputs:** All .md files in processes directory
    *   **Outputs:** List of process validation errors or warnings
5.  **Validate RACI Matrix**
    *   **Description:** Parse raci.md and verify each task has exactly one Accountable role and at least one Responsible role
    *   **Inputs:** raci.md file
    *   **Outputs:** List of RACI validation errors or warnings
6.  **Generate Validation Report**
    *   **Description:** Compile all validation results into a comprehensive report
    *   **Inputs:** All validation outputs from previous steps
    *   **Outputs:** Formatted validation report with errors, warnings, and success status
