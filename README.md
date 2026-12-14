<a href="https://github.com/ingotadp/ingot-sandbox">
    <img
        src="/assets/banners/main-banner.png"
        alt="A Modern, Highly Modular Hub-and-Spoke Application Delivery Platform (ADP)"
        width="1100"
        height="250"
        loading="lazy"
    />
</a>

# Ingot - Sandbox

[![Deploy](https://github.com/ingotadp/ingot-sandbox/actions/workflows/apply.yml/badge.svg)](https://github.com/ingotadp/ingot-sandbox/actions/workflows/apply.yml)
[![Security Gate](https://github.com/ingotadp/ingot-sandbox/actions/workflows/security-gate.yml/badge.svg)](https://github.com/ingotadp/ingot-sandbox/actions/workflows/security-gate.yml)
[![Licence: MIT](https://img.shields.io/badge/Licence-MIT-green.svg)](https://github.com/ingotadp/ingot-sandbox/blob/main/LICENSE)

<div align="justify">

> Ephemeral preview environments and empirical evaluation testbed for [**IngotADP**](https://github.com/ingotadp).   

</div>

## Overview

<div align="justify">

`ingot-sandbox` is the runtime delivery spoke of the IngotADP platform. It provisions isolated, ephemeral Google Cloud Run environments to validate container digests produced by [`ingot-build`](https://github.com/ingotadp/ingot-build). Every deployment authenticates keylessly via Google Cloud Workload Identity Federation (WIF) managed by [`ingot-core`](https://github.com/ingotadp/ingot-core) and passes pre-merge Policy-as-Code enforcement from [`ingot-secure`](https://github.com/ingotadp/ingot-secure).   

</div>

## Repository Structure

```text
ingot-sandbox/
├── .github/workflows/          # CI, security gate, deployment, verification, and TTL cleanup pipelines
├── environments/
│   └── bootstrap/              # Root Terraform configuration and remote GCS state backend
└── modules/
    └── ephemeral-preview/      # Reusable Terraform module for TTL-bounded Cloud Run services
```

## CI/CD & Governance Workflows

| Workflow | Trigger | Purpose |
| :--- | :--- | :--- |
| `lint.yml` | Pull Request | Runs `terraform fmt` and `terraform validate` across `environments/` and `modules/`. |
| `security-gate.yml` | Pull Request | Invokes the reusable `ingot-secure` gate (OPA/Conftest Rego policies, Trivy IaC scan, and Gitleaks). |
| `plan.yml` | Pull Request | Generates a speculative Terraform plan against the sandbox remote state backend. |
| `apply.yml` | Push / Dispatch | Provisions or updates the ephemeral Cloud Run preview service using pinned image digests. |
| `verify-runtime.yml` | Post-Deploy / Dispatch | Executes live HTTP readiness and endpoint health checks against the active Cloud Run revision. |
| `ttl-cleanup.yml` | Schedule / Dispatch | Tears down expired sandbox revisions and reclaims ephemeral resources automatically. |

# Licence

<div align="justify">

The `ingot-sandbox` repository is open source and provided under the [MIT License](https://github.com/ingotadp/ingot-sandbox/blob/main/LICENSE).   

</div>
