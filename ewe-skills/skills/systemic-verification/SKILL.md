---
name: "Systemic Verification"
description: "Choose the verification skill. Read Code Verification for the check order, or Headless Canvas Capture for a WebGL or Canvas page."
approved: Yes
created: 2026-12-04
license: "MIT"
metadata:
  author: "Main Agent"
  version: "1.0"
  last_updated: "2026-12-04"
  tags: [verification, checks, canvas]
tools: []
files:
  - code-verification/SKILL.md: "The check order, the incomplete-implementation patterns, and the test-quality rules"
  - headless-canvas-capture/SKILL.md: "Capture and verify a WebGL or Canvas 2D page"
---

# Systemic Verification

## Sub-skills

| Skill | Path | Use when |
| --- | --- | --- |
| Code Verification | `code-verification/SKILL.md` | You verify a unit before a commit. It owns the check order and the evidence rule. |
| Headless Canvas Capture | `headless-canvas-capture/SKILL.md` | The change renders a WebGL or Canvas 2D page. |

## How to apply

1. Read Code Verification for the check order.
2. Read Headless Canvas Capture only when the change renders a canvas.
3. Run the checks in the workbench. The check contract is in `letsbegin/Coordinator.md` section 7.
