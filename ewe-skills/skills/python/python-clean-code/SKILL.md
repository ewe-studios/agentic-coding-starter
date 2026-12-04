---
name: "Python Clean Code"
description: "Comprehensive Python development practices covering implementation, testing, Django, gRPC, and monorepo patterns"
approved: Yes
created: 2026-02-23
license: "MIT"
metadata:
  author: "Main Agent"
  version: "1.0"
  last_updated: "2026-02-23"
  tags: [python, clean-code, best-practices, django, grpc, testing, async, monorepo]
tools: []
files:
  - implementation/SKILL.md: "Clean implementation patterns with proper documentation and error handling"
  - testing/SKILL.md: "Testing excellence with pytest and property-based testing"
  - async/SKILL.md: "Async/await and asyncio patterns for non-blocking I/O"
  - directory-and-configuration/SKILL.md: "Project setup, virtual environments, and configuration"
  - django/models/SKILL.md: "Django model patterns with base classes and query optimization"
  - django/configuration/SKILL.md: "Django configuration with django-configurations and multi-tenancy"
  - django/testing/SKILL.md: "Django testing with pytest, Factory-Boy, and Given/When/Then"
  - grpc/services/SKILL.md: "gRPC service implementation with authentication and error handling"
  - grpc/protobuf/SKILL.md: "Protocol buffer patterns with code generation and organization"
  - monorepo/SKILL.md: "Monorepo structure with UV workspace and shared utilities"
---

# Python Clean Code

## Repeatable checks

If an example becomes a repeatable check, add it to the workbench `checks/` directory.
The check contract is in `letsbegin/Coordinator.md` section 7 and `letsbegin/templates/check.md`.
Do not embed a one-off script in this skill.

## Overview

This skill consolidates comprehensive Python development practices into a modular structure. Each sub-skill focuses on a specific aspect of Python development, providing detailed guidance, examples, and best practices.

Whether you're setting up a new project, implementing features, writing tests, working with Django or gRPC, or managing a monorepo, this skill provides the foundational knowledge and patterns needed for clean, idiomatic Python development.

All sub-skills are approved and ready for use. Each can be read independently based on your current task.

## Which Sub-Skill Should I Read?

### Core Python Practices

| Task Type | Sub-Skill | Path |
|-----------|-----------|------|
| **Setting up a Python project** | Directory and Configuration | [`directory-and-configuration/SKILL.md`](directory-and-configuration/SKILL.md) |
| **Installing Python and tools** | Directory and Configuration | [`directory-and-configuration/SKILL.md`](directory-and-configuration/SKILL.md) |
| **Writing implementation code** | Clean Implementation | [`implementation/SKILL.md`](implementation/SKILL.md) |
| **Documenting code** | Clean Implementation | [`implementation/SKILL.md`](implementation/SKILL.md) |
| **Error handling patterns** | Clean Implementation | [`implementation/SKILL.md`](implementation/SKILL.md) |
| **Writing or reviewing tests** | Testing Excellence | [`testing/SKILL.md`](testing/SKILL.md) |
| **Property-based testing** | Testing Excellence | [`testing/SKILL.md`](testing/SKILL.md) |
| **Working with async/await** | Async Code | [`async/SKILL.md`](async/SKILL.md) |
| **Using asyncio** | Async Code | [`async/SKILL.md`](async/SKILL.md) |

### Django Framework

| Task Type | Sub-Skill | Path |
|-----------|-----------|------|
| **Django models and ORM** | Django Models | [`django/models/SKILL.md`](django/models/SKILL.md) |
| **Query optimization** | Django Models | [`django/models/SKILL.md`](django/models/SKILL.md) |
| **Django configuration** | Django Configuration | [`django/configuration/SKILL.md`](django/configuration/SKILL.md) |
| **Environment management** | Django Configuration | [`django/configuration/SKILL.md`](django/configuration/SKILL.md) |
| **Multi-tenancy patterns** | Django Configuration | [`django/configuration/SKILL.md`](django/configuration/SKILL.md) |
| **Django testing** | Django Testing | [`django/testing/SKILL.md`](django/testing/SKILL.md) |
| **Factory-Boy fixtures** | Django Testing | [`django/testing/SKILL.md`](django/testing/SKILL.md) |

### gRPC Services

| Task Type | Sub-Skill | Path |
|-----------|-----------|------|
| **Implementing gRPC services** | gRPC Services | [`grpc/services/SKILL.md`](grpc/services/SKILL.md) |
| **gRPC authentication** | gRPC Services | [`grpc/services/SKILL.md`](grpc/services/SKILL.md) |
| **Protocol buffer definitions** | gRPC Protobuf | [`grpc/protobuf/SKILL.md`](grpc/protobuf/SKILL.md) |
| **Protobuf code generation** | gRPC Protobuf | [`grpc/protobuf/SKILL.md`](grpc/protobuf/SKILL.md) |

### Monorepo

| Task Type | Sub-Skill | Path |
|-----------|-----------|------|
| **Monorepo organization** | Monorepo Structure | [`monorepo/SKILL.md`](monorepo/SKILL.md) |
| **UV workspace setup** | Monorepo Structure | [`monorepo/SKILL.md`](monorepo/SKILL.md) |
| **Shared utilities (ca-lib)** | Monorepo Structure | [`monorepo/SKILL.md`](monorepo/SKILL.md) |

## Sub-Skills Reference

### Core Practices

#### 1. Directory and Configuration
**Path**: [`directory-and-configuration/SKILL.md`](directory-and-configuration/SKILL.md)

Set up Python projects with proper structure, virtual environments, and tool configuration.

#### 2. Clean Implementation
**Path**: [`implementation/SKILL.md`](implementation/SKILL.md)

Write clean, well-documented Python code with proper error handling and type safety. Includes documentation patterns, error handling, security, and Pythonic patterns.

#### 3. Testing Excellence
**Path**: [`testing/SKILL.md`](testing/SKILL.md)

Write proper, clear tests that validate both valid and invalid inputs with explicit assertions. Covers pytest, property-based testing with Hypothesis, and Docker integration.

#### 4. Async Code
**Path**: [`async/SKILL.md`](async/SKILL.md)

Write robust async/await code using asyncio with proper non-blocking patterns. Covers event loops, task spawning, and concurrent programming.

### Django Framework

#### 5. Django Models
**Path**: [`django/models/SKILL.md`](django/models/SKILL.md)

Django model patterns with base classes, query optimization, and real database testing. Prevent N+1 queries and use proper ORM patterns.

#### 6. Django Configuration
**Path**: [`django/configuration/SKILL.md`](django/configuration/SKILL.md)

Django configuration patterns with django-configurations, environment management, and multi-tenancy support.

#### 7. Django Testing
**Path**: [`django/testing/SKILL.md`](django/testing/SKILL.md)

Django testing patterns with pytest, Factory-Boy, Given/When/Then structure, and 100% coverage requirement.

### gRPC Services

#### 8. gRPC Services
**Path**: [`grpc/services/SKILL.md`](grpc/services/SKILL.md)

gRPC service implementation patterns with authentication, error handling, and service registration.

#### 9. gRPC Protobuf
**Path**: [`grpc/protobuf/SKILL.md`](grpc/protobuf/SKILL.md)

Protocol buffer patterns with imports, code generation, and protobuf organization.

### Monorepo

#### 10. Monorepo Structure
**Path**: [`monorepo/SKILL.md`](monorepo/SKILL.md)

Monorepo organization with workspace configuration, shared utilities (ca-lib), and cross-service dependencies.

## How to Use This Skill

1. **Identify your task** - Use the tables above to determine which sub-skill applies
2. **Read the specific sub-skill** - Each sub-skill is complete and standalone
3. **Follow cross-references** - Sub-skills reference each other when topics overlap
4. **Check examples** - Each sub-skill has its own `examples/` directory with detailed guides

**Important**: This parent skill provides navigation only. The actual implementation guidance, examples, and patterns are in the individual sub-skills.

## Related Skills

For distributed systems patterns, see the Rust distributed systems skills.

---

**Usage Type**: EDUCATIONAL

This is a navigation skill. Load the specific sub-skills for actual implementation guidance.
