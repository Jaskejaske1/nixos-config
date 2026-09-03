# Tacos

Tacos is my personal, AI-first NixOS workstation.

It is built for one primary user: Jasper, and one immediate target machine:
`strawberryhat`.

## Purpose

Tacos is my daily operating system for:

- school and studying
- taking and organizing notes
- browsing, communication, and normal desktop work
- programming by hand
- AI-assisted software development
- Electronics-ICT coursework
- infrastructure, networking, and security work
- embedded and electronics projects
- maintaining the operating system itself with AI assistance

Tacos is not initially designed as a general-purpose distribution for arbitrary
users. Reusability is welcome, but my own reliable daily workflow is the first
priority.

## Platform

- NixOS
- Nix flakes
- Home Manager integrated into the NixOS configuration
- Wayland desktop
- Zed as the primary editor
- Git as the source of truth for operating-system configuration

VS Code may be provided for compatibility with projects or extensions that need
it, but it is not the primary Tacos editor.

## Principles

### Reliability first

The workstation must remain dependable enough to use every day for school and
project work.

Experimental components must not compromise the ability to boot, log in,
suspend, connect to networks, use audio, or perform normal desktop work.

### Declarative system management

Persistent system and user configuration belongs in this repository.

NixOS manages machine and system state.
Home Manager manages user and session state.

Imperative changes to the live machine are not a substitute for declarative
configuration.

### AI-first, human-controlled

AI agents are expected to perform a substantial part of implementation,
maintenance, diagnostics, and configuration work.

The intended control flow is:

    human intent
        -> AI changes repository
        -> Git diff/review
        -> evaluation/check
        -> build
        -> activation
        -> NixOS generation

AI agents must prefer changing declarative source over mutating the live
machine directly.

### Integrated desktop

Tacos should feel like one coherent operating system rather than a collection
of unrelated dotfiles.

The desktop must support mouse and touchpad use as first-class interaction
methods. Keyboard shortcuts should make experienced use faster, not be required
for basic operation.

### Project-scoped development environments

The base workstation provides the tools needed to enter and manage projects.

Language runtimes, SDKs, compilers, and project-specific dependencies should
normally be declared by the project through Nix development shells and direnv
instead of accumulating globally in the operating system.

### Simple architecture

Do not create abstraction layers, options, module hierarchies, or directories
for hypothetical future requirements.

Structure should grow only when an actual responsibility requires separation.

## Identity

- Product: `Tacos`
- Repository: `Jaskejaske1/tacos`
- Primary host: `strawberryhat`
- Primary user: `jaske`
