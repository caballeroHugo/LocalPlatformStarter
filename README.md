# Local Platform Starter

**Local Platform Starter** is a learning project focused on **Platform Engineering**.

The goal is to build a lightweight local platform that helps development teams create, run, test, deploy, and observe an API without having to directly manage all the underlying technical complexity.

This project does not aim to reproduce a full enterprise-grade platform. Instead, it is designed to demonstrate the core principles of Platform Engineering through a local, simple, and understandable environment.

## Project Goal

The goal of this project is to build a **local paved path** for API development and deployment.

A developer should be able to start from a simple need:

> “I want to create an API, run it locally, test it, deploy it, and quickly understand whether it works.”

The platform should provide a standardized, documented, and supportable workflow with simple commands.

Example target experience:

```bash
platform init
platform new api my-service
platform dev my-service
platform test my-service
platform deploy my-service
platform status my-service
platform logs my-service
platform destroy
```

## Why This Project Exists

In many organizations, application teams have to assemble and operate many tools by themselves to develop, test, deploy, and run their services.

This often creates several problems:

* high cognitive load;
* inconsistent practices across teams;
* repeated mistakes on common topics;
* strong dependency on infrastructure experts;
* difficulty diagnosing issues;
* limited standardization across services.

Platform Engineering aims to address these problems by providing internal platforms that simplify the use of technical tools, while keeping application teams responsible for their services.

This project explores that idea at a small scale.

## Vision

Local Platform Starter should be designed as an **internal product for developers**.

The platform should not only provide scripts or tools. It should offer a coherent, simple, and reliable developer experience.

The guiding principles are:

* simplify frequent tasks;
* hide unnecessary complexity;
* standardize practices;
* make services observable by default;
* make diagnostics easier;
* document supported workflows;
* make the recommended path easier than the alternatives.

## What This Project Should Enable

Over time, this project should enable developers to:

* create an API from a standard template;
* run the API in local development mode;
* execute tests;
* build a Docker image;
* deploy the service to a local Kubernetes cluster;
* expose the service through a local URL;
* inspect logs;
* check the service status;
* access simple metrics;
* clean up the environment.

## Main Paved Path

The first paved path provided by this project is:

> Create and deploy a standardized API locally.

This workflow should cover the essential lifecycle of an application service.

### 1. Initialize the Platform

The following command prepares the local environment:

```bash
platform init
```

It may, for example:

* create a local Kubernetes cluster;
* prepare the required namespaces;
* install an ingress controller;
* install observability components;
* check local dependencies;
* display useful URLs.

### 2. Create a New API

The following command generates a new application service:

```bash
platform new api my-service
```

The generated service should follow the platform standards:

* consistent base structure;
* health endpoint;
* readiness endpoint;
* metrics endpoint;
* standard Dockerfile;
* local configuration;
* basic tests;
* minimal documentation.

### 3. Run the Service in Development Mode

The following command starts the service locally:

```bash
platform dev my-service
```

The objective is to provide a fast development loop.

Developers should be able to modify code, restart or reload the service easily, and quickly check its behavior.

### 4. Test the Service

The following command runs the service tests:

```bash
platform test my-service
```

The platform should encourage a standardized testing practice, even if it remains minimal at first.

### 5. Deploy the Service

The following command deploys the service to the local environment:

```bash
platform deploy my-service
```

For a simple use case, the developer should not have to write Kubernetes manifests directly.

The platform handles the deployment according to its conventions.

### 6. Check the Service Status

The following command provides a summary of the service state:

```bash
platform status my-service
```

It may display:

* deployment status;
* related pods;
* local service URL;
* available endpoints;
* recent Kubernetes events;
* detected errors.

### 7. View Logs

The following command displays the service logs:

```bash
platform logs my-service
```

The goal is to make troubleshooting easier without requiring developers to know every Kubernetes command.

### 8. Clean Up the Environment

The following command removes the created resources:

```bash
platform destroy
```

It allows the environment to return to a clean state.

## Application Standards

Services created through the platform should follow a few simple standards.

Each API should expose:

```text
/health
/ready
/metrics
```

The `/health` endpoint indicates whether the application is alive.

The `/ready` endpoint indicates whether the application is ready to receive traffic.

The `/metrics` endpoint exposes metrics that can be used by the platform.

Logs should be readable, structured when possible, and useful for troubleshooting.

## Expected Developer Experience

Developer experience is at the center of this project.

A developer should not need to understand all the details of Kubernetes, Docker, Helm, or observability tooling to use the standard workflow.

The platform should provide simple commands, clear messages, and concise documentation.

A good developer experience means:

* few commands to remember;
* understandable errors;
* sensible defaults;
* documentation directly related to real use cases;
* accessible diagnostics;
* quick onboarding.

## Suggested Technical Stack

The stack may evolve, but an initial version can rely on:

* **Docker** for containerization;
* **k3d** to run a lightweight local Kubernetes cluster;
* **Kubernetes** as the orchestration layer;
* **Helm** or **Kustomize** for application packaging;
* **Tilt** to improve the local development loop;
* **Prometheus** for metrics;
* **Grafana** for visualization;
* **Make**, **Taskfile**, or a small custom CLI to expose platform commands.

The choice of tools is not the core of the project. What matters most is building a coherent experience for the platform user.

## What This Project Is Not

This project is not:

* a production platform;
* a replacement for a cloud provider;
* an advanced Kubernetes project;
* a random collection of tools;
* a simple automation script;
* a complete demonstration of every DevOps practice.

The goal is to learn how to think like a platform team.

## Platform Engineering Principles Illustrated

This project puts several key Platform Engineering principles into practice.

### Paved Path

The project provides a recommended path to create and deploy an API.

This path is not necessarily mandatory, but it should be simple, useful, and reliable enough to become the natural choice.

### Self-Service

Developers should be able to perform common operations by themselves, without waiting for an infrastructure team.

### Abstraction

The platform hides part of the complexity of the underlying tools.

Developers use simple commands, while the platform orchestrates Docker, Kubernetes, deployment, logs, and metrics.

### Standardization

Services created through the platform follow the same conventions.

This makes maintenance, support, troubleshooting, and future evolution easier.

### Supportability

The platform should be designed to be supported.

It should help users understand what is wrong when a service does not start, does not respond, or does not deploy correctly.

### Observability by Default

Services should be observable from the beginning.

Logs, metrics, and health endpoints should not be added later as an afterthought. They should be part of the initial standard.

## Indicative Roadmap

### Version 1 — MVP

Goal: provide a simple API creation and deployment workflow.

Features:

* initialize the local platform;
* create an API from a template;
* run the service locally;
* execute tests;
* build a Docker image;
* deploy to a local Kubernetes cluster;
* view logs;
* clean up the environment.

### Version 2 — Observability

Goal: make services easier to understand and troubleshoot.

Features:

* application metrics;
* simple Grafana dashboard;
* more readable logs;
* enriched `platform status` command;
* troubleshooting documentation.

### Version 3 — Developer Experience

Goal: improve the overall workflow.

Features:

* better error handling;
* clearer CLI messages;
* hot reload;
* automatic prerequisite checks;
* use-case-oriented documentation;
* diagnostic commands.

### Version 4 — Lightweight Governance

Goal: introduce simple rules without making the platform heavy.

Features:

* validation of application standards;
* checks for required endpoints;
* naming conventions;
* minimal configuration rules;
* documentation of responsibilities between platform and application teams.

## Success Criteria

The project will be considered successful if a developer can:

* create an API without knowing the internal details of the platform;
* run it quickly;
* test it;
* deploy it locally;
* check its status;
* read its logs;
* understand common errors;
* follow simple documentation.

The project should remain lightweight, understandable, and maintainable.
