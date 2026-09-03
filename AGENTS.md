# AGENTS.md

## Purpose

This repository defines Tacos, Jasper's personal AI-first NixOS workstation.

AI coding agents are expected to actively implement and maintain this
configuration.

## Source of truth

Persistent operating-system configuration must be represented declaratively in
this repository.

Prefer:

    edit repository -> inspect diff -> evaluate -> build -> activate

over imperative mutation of the live machine.

## Responsibility boundaries

NixOS configuration owns:

- boot and kernel configuration
- hardware support
- filesystems
- networking
- system services
- security policy
- system-wide packages
- users and groups

Home Manager owns:

- user applications
- shell configuration
- editor configuration
- desktop-session configuration
- user services
- dotfiles
- application preferences

Host-specific configuration belongs under the host definition and must not leak
into reusable Tacos modules.

Project-specific language runtimes and dependencies should normally live in
project flakes/devShells rather than the global workstation configuration.

## Change policy

Agents may autonomously:

- create and reorganize declarative configuration
- add or remove ordinary workstation packages
- configure Home Manager
- format Nix files
- evaluate configurations
- perform non-activating builds
- update documentation

Explicit user approval is required before:

- repartitioning or formatting storage
- changing filesystems
- changing the bootloader
- destructive cleanup
- deleting NixOS generations
- modifying authentication in a way that could prevent login
- exposing network services
- activating a configuration when the change has significant system-level risk

## Reliability

Tacos is a daily school and development workstation.

Prefer boring, well-supported components over experimental replacements when
the latter materially reduce reliability.

Do not introduce dependencies merely because they are fashionable or common in
other desktop configurations.

## Architecture

Keep the repository understandable to someone who knows basic NixOS but is
still learning the deeper module system.

Do not add abstractions for hypothetical future use.

When a file becomes responsible for unrelated concerns, split it along actual
responsibility boundaries.

## AI behavior

Explain material architectural choices.

Do not silently work around failed Nix evaluation, warnings, or build errors.

Do not treat imperative fixes as completed configuration work.

When changing the system, leave the repository in a state that another AI agent
or the human owner can understand and continue from.
