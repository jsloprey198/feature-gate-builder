# Feature Gate Builder

A comprehensive framework for managing feature deployment, calculating financial margins, and defining detailed system specifications.

Feature Gate Builder is designed to provide structured control over software development lifecycles by integrating feature management, sophisticated financial model calculations, and precise system specifications into a unified operational framework.

## ✨ Features

*   **Feature Deployment Management:** Core functionality for defining, tracking, and executing feature gates, ensuring controlled rollout and deployment processes.
*   **Financial Margin Calculation:** Integrated system for calculating relevant financial margins based on deployment status and activity, providing clear business intelligence.
*   **System Specification Definition:** Robust structure for defining and organizing detailed system specifications, linking code concepts directly to actionable requirements.
*   **Actor-Based Gates:** Supports sophisticated gate definitions based on actor interaction tracking (e.g., percentage of time/actors contributing to decisions).
*   **Node and Network Definitions:** Mechanisms for defining and organizing system components and network architectures.
*   **Data Migration Management:** Tools for managing data migration processes associated with feature releases.
*   **Testing and Validation:** Extensive test suites and report structures ensure the integrity and accuracy of all calculations and gates.

## 📚 Repository Structure Highlights

The repository contains layered components dedicated to defining system structure, managing data, executing core logic, and enforcing rules:

*   **Core Logic (`src/core/`):** Contains the central engine for feature gating, percentage-based rules, API minting, and update generation.
*   **System Specifications & Configuration:** YAML files (`localization.yaml`, `chart_guide.yaml`, `pipeline_definition.yaml`) define the framework's metadata and deployment flow.
*   **Network Definitions:** Specialized files define system nodes and network dependencies (`src/network/castro_node_def.rb`, `src/network/jstro_node_def.rb`).
*   **Database Layer:** Handles necessary structured data management and migration commands (`src/db/data_migration.rb`).
*   **Testing Infrastructure:** Comprehensive testing methods ensure reliability across financial calculations, feature synchronization, and basic object validation.

## 🚀 Setup

To get the Feature Gate Builder running, the repository relies on Ruby dependencies and established workflow definitions.

### Prerequisites

*   Ruby

### Installation

1.  Clone the repository:
    ```bash
    git clone https://github.com/jsloprey198/feature-gate-builder.git
    cd feature-gate-builder
    ```

2.  Install Ruby dependencies using the managed environment setup:
    ```bash
    bundle install
    ```

### Workflow and CI/CD

The project defines configuration files and automation workflows suitable for continuous delivery:

*   **Pipelines:** Detailed pipeline definitions (`pipeline_definition.yaml`) dictate the build and deployment flow integrated with the feature gates.
*   **Automation:** Configurations within `github_actions` define the mechanics for automated system checks and reporting.

To run defined system features, users will typically interact through the defined API pathways and configuration files:

*   **API Functions:** Access provided through modules such as `src/api/mint_import.rb`.
*   **Documentation:** Read functional guidance in the configuration and markdown documents (e.g., `chart_guide.yaml`).