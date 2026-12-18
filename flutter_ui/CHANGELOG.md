# Changelog

## Unreleased

### Added
- Page, tab, list, navigation bar, sheet and dialog animations that respect the
  system reduce-motion setting.
- Tests for the engine, decision rules, support messages, CSV parsing, record
  serialisation, the practice exercises and palette contrast.
- GitHub Actions workflow that checks formatting, analysis and tests.
- Engine notes in `docs/engine.md`.

### Changed
- Emotion keywords match whole words instead of substrings.
- Support messages stay the same while the user types, and read more naturally.
- Tertiary text colours in both themes now meet 4.5:1 contrast.
- The engine is split into lexicon, decision rules and message modules.
- Both CSV loaders share one table reader.

### Fixed
- CSV fields containing doubled quotes keep the literal quote.
