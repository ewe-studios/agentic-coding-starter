# Skills map

The coordinator reads this map. It gives an agent only the skills that the task needs.
All paths are relative to `.agents/ewe-skills/skills/`.

## How to use the map

1. Find the row whose "Use when" matches the unit or the agent's task.
2. Add the path to the agent brief. State why the agent needs it.
3. Copy the selected rows into `WORKBENCH.md` under `## Skills`.
4. Do not give an agent every skill. Give only the skills that its task needs.

## Process

| Skill | Path | Use when |
| --- | --- | --- |
| lets-begin | `letsbegin/SKILL.md` | Start or resume a workbench. |
| lets-begin-story | `letsbegin/story/SKILL.md` | Discuss and write a story. |
| spec-by-example | `letsbegin/story/spec-by-example/SKILL.md` | Write a story and its features. |
| lets-begin-task | `letsbegin/tasks/SKILL.md` | Run a task outside a story. |
| Systemic Implementation | `systemic-implementation/SKILL.md` | Choose the implementation skill. |
| Systemic Verification | `systemic-verification/SKILL.md` | Choose the verification skill. |
| Test-Driven Development (TDD) | `systemic-implementation/test-driven-development/SKILL.md` | Write a test before the code. |
| Implementation Practices | `systemic-implementation/implementation-practices/SKILL.md` | Implement one item at a time. |
| Code Verification | `systemic-verification/code-verification/SKILL.md` | Verify a change before a commit. |
| Headless Canvas Capture | `systemic-verification/headless-canvas-capture/SKILL.md` | Check a WebGL or Canvas page. |
| Git Workflow | `git-workflow/SKILL.md` | Commit and push. |

## Rust

| Skill | Path | Use when |
| --- | --- | --- |
| Rust Clean Code | `rust/SKILL.md` | Start Rust work. It indexes the Rust skills. |
| Rust Clean Implementation | `rust/implementation/SKILL.md` | Write Rust code. |
| Rust Testing Excellence | `rust/testing/SKILL.md` | Write Rust tests. |
| Rust with Async Code | `rust/tokio/SKILL.md` | Write async Rust with Tokio. |
| Rust Directory and Configuration | `rust/directory-and-configuration/SKILL.md` | Set up a Rust crate. |
| Rust Valtron | `rust/valtron/SKILL.md` | Use or extend Valtron. It indexes the Valtron skills. |
| Rust Valtron Iterator Creation | `rust/valtron/iterators/SKILL.md` | Implement a `TaskIterator` or `StreamIterator`. |
| Rust Valtron Usage | `rust/valtron/usage/SKILL.md` | Use Valtron in sync or async code. |
| Deterministic Simulation Testing | `rust/tokio/dst/SKILL.md` | Test a distributed Rust system with turmoil. |

## Python

| Skill | Path | Use when |
| --- | --- | --- |
| Python Clean Code | `python/python-clean-code/SKILL.md` | Start Python work. It indexes the Python skills. |
| Python Clean Implementation | `python/python-clean-code/implementation/SKILL.md` | Write Python code. |
| Python Testing Excellence | `python/python-clean-code/testing/SKILL.md` | Write Python tests. |
| Python with Async Code | `python/python-clean-code/async/SKILL.md` | Write async Python. |
| Python Directory and Configuration | `python/python-clean-code/directory-and-configuration/SKILL.md` | Set up a Python project. |
| Python Django Configuration | `python/python-clean-code/django/configuration/SKILL.md` | Configure Django. |
| Python Django Models | `python/python-clean-code/django/models/SKILL.md` | Write Django models. |
| Python Django Testing | `python/python-clean-code/django/testing/SKILL.md` | Test Django code. |
| Python gRPC Protobuf | `python/python-clean-code/grpc/protobuf/SKILL.md` | Define protobuf messages. |
| Python gRPC Services | `python/python-clean-code/grpc/services/SKILL.md` | Write gRPC services. |
| Python Monorepo Structure | `python/python-clean-code/monorepo/SKILL.md` | Organize a Python monorepo. |

## Design and research

| Skill | Path | Use when |
| --- | --- | --- |
| Mobile Designing | `mobile-designing/SKILL.md` | Choose the Android or iOS design skill. |
| Games | `games/SKILL.md` | Choose a game design skill. |
| Researching | `researching/SKILL.md` | Choose a research skill. |
| android-material-design | `mobile-designing/android-material-design/SKILL.md` | Design an Android screen. |
| ios-human-interface-design | `mobile-designing/ios-human-interface-design/SKILL.md` | Design an iPhone screen. |
| Reference Art Direction | `games/reference-art-direction/SKILL.md` | Turn a reference image into design tokens. |
| Local Research Hub | `researching/local-research-hub/SKILL.md` | Serve a research repository. |

## Selection examples

| Task | Skills |
| --- | --- |
| Write a Rust feature test first | `systemic-implementation/test-driven-development/SKILL.md`, `rust/testing/SKILL.md`, `rust/implementation/SKILL.md` |
| Use Valtron in an async service | `rust/valtron/SKILL.md`, `rust/valtron/usage/SKILL.md`, `rust/tokio/SKILL.md` |
| Add a Django model and its test | `python/python-clean-code/django/models/SKILL.md`, `python/python-clean-code/django/testing/SKILL.md`, `python/python-clean-code/testing/SKILL.md` |
| Verify and commit a Rust change | `systemic-verification/code-verification/SKILL.md`, `rust/SKILL.md`, `git-workflow/SKILL.md` |
| Check a WebGL page | `systemic-verification/headless-canvas-capture/SKILL.md` |
