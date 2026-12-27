# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [0.4.0] - 2026-12-27

### Added

- [#28](https://github.com/danger/danger-pr-comment/pull/28): Optionally delete an existing report comment when its findings clear - [@dblock](https://github.com/dblock).

### Changed

- [#36](https://github.com/danger/danger-pr-comment/pull/36): Update ruby-gem-release to 0.12.0, grant its release workflow `actions: read`, and add a `dry-run` input to the release workflow - [@dblock](https://github.com/dblock).
- [#35](https://github.com/danger/danger-pr-comment/pull/35): Pin GitHub Actions to commit SHAs, and have Dependabot update ruby-gem-release and its release workflow in one pull request - [@dblock](https://github.com/dblock).
- [#33](https://github.com/danger/danger-pr-comment/pull/33): Update commonmarker to 3.1 and danger-changelog to 1.0 - [@dblock](https://github.com/dblock).
- [#30](https://github.com/danger/danger-pr-comment/pull/30): Update ruby-gem-release to 0.9.0, adding the now optional Commonmarker, and update development dependencies - [@dblock](https://github.com/dblock).
- [#27](https://github.com/danger/danger-pr-comment/pull/27): Default `dry_run` diff to the PR event's base/head SHAs, falling back to `origin/<default_branch>` - [@dblock](https://github.com/dblock).
- [#32](https://github.com/danger/danger-pr-comment/pull/32): Pin the actions in all workflows to commit SHAs of their latest releases, so repositories can require full-length commit SHA pins, and keep them current with Dependabot - [@dblock](https://github.com/dblock).

## [0.3.0] - 2026-11-18

### Added

- [#23](https://github.com/danger/danger-pr-comment/pull/23): Add a shared Markdown renderer, a packaged local preview command, automatic Actions summaries, and fixture-driven installed-gem consumer scenarios; use the effective rendered body for empty-comment decisions and preserve spacing before the run link - [@dblock](https://github.com/dblock).
- [#22](https://github.com/danger/danger-pr-comment/pull/22): Add a default-true `comment-empty` input to skip new empty-report comments when disabled while still updating existing reports - [@dblock](https://github.com/dblock).

### Fixed

- [#25](https://github.com/danger/danger-pr-comment/pull/25): Restore installed-consumer CI after combining report previews and PR matching by supplying independent workflow/PR fixtures and evaluating the actual workflow expressions - [@dblock](https://github.com/dblock).
- [#24](https://github.com/danger/danger-pr-comment/pull/24): Resolve report targets from a unique current open PR matching the run's source and head before comment access, skip routine PR races with notices, and document the allowed-base policy and current-state matching limitations - [@dblock](https://github.com/dblock).
- [#21](https://github.com/danger/danger-pr-comment/pull/21): Find sticky comments across all pages, update only the Actions bot's own report markers, and serialize writers by PR source and marker - [@dblock](https://github.com/dblock).

### Changed

- [#19](https://github.com/danger/danger-pr-comment/pull/19): Update ruby-gem-release to 0.6.0 and migrate the release context and recovery instructions - [@dblock](https://github.com/dblock).
- [#18](https://github.com/danger/danger-pr-comment/pull/18): Point the README, installer, gemspec, and release tooling at the `danger` organization after the repository transfer - [@numbata](https://github.com/numbata).
- [#16](https://github.com/danger/danger-pr-comment/pull/16): Remove the `RELEASERS` allowlist and actor-matching release gate in favor of GitHub environment approval configuration - [@dblock](https://github.com/dblock).
- [#15](https://github.com/danger/danger-pr-comment/pull/15): Migrate release automation to [ruby-gem-release](https://github.com/dblock/ruby-gem-release) 0.4.0, preserving release access restrictions and workflow reference updates while allowing unpublished maintenance versions below the latest release - [@dblock](https://github.com/dblock).

## [0.2.0] - 2026-11-07

### Added

- [#14](https://github.com/danger/danger-pr-comment/pull/14): Add SimpleCov coverage reporting to Coveralls - [@dblock](https://github.com/dblock).
- [#13](https://github.com/danger/danger-pr-comment/pull/13): Add a `gemfile` input to the Danger Run workflow for selecting a non-default Gemfile - [@dblock](https://github.com/dblock).
- [#10](https://github.com/danger/danger-pr-comment/pull/10): Automate release changelog preparation and update workflow tag references in the README, installer, and installer specs - [@dblock](https://github.com/dblock).
- [#12](https://github.com/danger/danger-pr-comment/pull/12): Add a version input and restricted access to the release workflow, and reject versions that already exist - [@numbata](https://github.com/numbata).

## [0.1.1] - 2026-10-21

### Added

- [#2](https://github.com/danger/danger-pr-comment/pull/2): Add automated releases using RubyGems Trusted Publishing, with release validation, GitHub release creation, and next development version preparation - [@dblock](https://github.com/dblock).
- [#6](https://github.com/danger/danger-pr-comment/pull/6): Setup danger workflows as an example - [@numbata](https://github.com/numbata).
- [#1](https://github.com/danger/danger-pr-comment/pull/1): Add comprehensive test suite with RSpec, Rubocop, and CI - [@dblock](https://github.com/dblock).
* [#4](https://github.com/danger/danger-pr-comment/pull/4): Improve install script documentation - [@dblock](https://github.com/dblock).

### Fixed

- [#7](https://github.com/danger/danger-pr-comment/pull/7): Add required permissions to workflow examples and templates - [@numbata](https://github.com/numbata).

## [0.1.0] - 2024-01-01

### Added

- Initial release
- `DangerPrComment::Reporter` class for JSON report generation
- Shared Dangerfile for automatic report export via `at_exit` hook
- Reusable GitHub Actions workflow `danger-run.yml` for running Danger
- Reusable GitHub Actions workflow `danger-comment.yml` for posting PR comments
- Installation script `scripts/install-workflows.sh`
