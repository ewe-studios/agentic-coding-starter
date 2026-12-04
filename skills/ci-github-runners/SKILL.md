---
name: "CI GitHub runners"
description: "Hardware virtualisation on GitHub-hosted runners: enable /dev/kvm, use /dev/net/tun, and the runner limits"
approved: Yes
created: 2026-11-30
license: "MIT"
metadata:
  author: "Main Agent"
  version: "1.0"
  last_updated: "2026-11-30"
  tags: [ci, github-actions, kvm, firecracker, runners, tun]
tools: [Bash]
files: []
---

# CI GitHub runners

## Overview

A standard x64 `ubuntu-latest` runner has hardware virtualisation. The runner user cannot open
`/dev/kvm` until a udev rule sets its mode. `/dev/net/tun` exists, but a new interface needs
`CAP_NET_ADMIN`.

GitHub calls nested virtualisation undocumented and unsupported. It works today on x64
`ubuntu-latest` and can stop working after a runner image update. Keep a job that needs it
small, and give the job a clear failure when the device is absent.

## When to Use

- A job runs a micro virtual machine (VM): Firecracker, QEMU or a similar monitor.
- A job creates a TAP or TUN interface.
- A test skips because it cannot open a device, and you must decide whether to fix the runner
  or the test.

## The device rule

Run this step first, directly on `ubuntu-latest`, before any step that starts a VM:

```yaml
- name: Configure /dev/kvm and /dev/net/tun
  run: |
    echo 'KERNEL=="kvm", GROUP="kvm", MODE="0666", OPTIONS+="static_node=kvm"' \
      | sudo tee /etc/udev/rules.d/99-kvm4all.rules
    sudo udevadm control --reload-rules
    sudo udevadm trigger --name-match=kvm
    ls -l /dev/kvm /dev/net/tun
```

`OPTIONS+="static_node=kvm"` creates the node when the rule loads. Without it, the node can be
missing on a fresh runner.

Do not add the runner user to the `kvm` group with `usermod`. The runner process already runs,
so the group change does not apply to it. The mode 0666 rule applies at once.

## The TUN device

`/dev/net/tun` is present. Opening it to create a new interface needs `CAP_NET_ADMIN`, so
`chmod 666` alone does not help.

Prefix the command that creates the interface with `sudo`:

```bash
sudo ip tuntap add dev tap0 mode tap user "$USER"
```

A helper program that creates the interface also needs root or the capability. A test that
prints `helper=false` is telling you this.

## Limits

| Runner | `/dev/kvm` | Notes |
|---|---|---|
| `ubuntu-latest` (x64) | yes, after the udev rule | The supported case. |
| `ubuntu-24.04-arm` | no | The ARM64 fleet does not expose it. |
| `ubuntu-slim` | no | It runs in a container on a shared host. |
| A job with `container:` | not by default | Add `--device=/dev/kvm --device=/dev/net/tun --cap-add=NET_ADMIN` to the container options. |

If a job container is in use, the udev rule runs inside the container and does not reach the
host device. Pass the devices and the capability in `options`.

## In this repository

The `sandbox-e2e` job runs real Firecracker tests on `ubuntu-latest`. It sets
`EWE_SANDBOX_E2E_REQUIRED=1` when `/dev/kvm` exists, so a skipped microVM test fails the job.
Keep the job on x64 `ubuntu-latest` and out of a job container. The Cloudflare container suite
is not in that workflow: the local runtime serves one container Durable Object per isolate
(#1409, #1221).

## Sources

- GitHub-hosted runners: <https://docs.github.com/en/actions/concepts/runners/github-hosted-runners>
- Private networking with WireGuard and TUN: <https://docs.github.com/en/actions/concepts/runners/private-networking>
- KVM device rule: <https://github.com/catthehacker/docker_images/issues/146>
- Nested virtualisation discussion: <https://github.com/actions/runner-images/issues/14062>
