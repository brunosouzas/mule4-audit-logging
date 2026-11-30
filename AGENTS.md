# mule4-audit-logging: project context

## Purpose

A reusable DataWeave library for structured operational audit events in Mule 4.

Stack: DataWeave 2.9, Maven, GitHub Actions
Integration branch: `main`
Data: none
Article: none

## Layout and operation sources

- [README.md](README.md) and `docs/`: update them in the pull request that changes a public function.
- `src/main/dw/audit/`: the library. `src/test/dw/audit/`: its tests.
- Build and test: `mvn -B clean verify` (Java 17, Maven 3.9); CI runs it on pull requests and on `main` (`.github/workflows/ci.yml`).
- Delivery: nothing is published; users build and install the library. Releases: none yet. Change the POM version in the pull request that changes the library.

GitHub default branch inspected on 2026-10-06: `main`. Release bases are defined by the project sources, separately from that setting. Build/publish commands mentioned by those sources are context, not authorization.

## Project rules

Before planning, reviewing or changing this project, read [the applicable project rules](rules/README.md).
