# Changelog

All notable changes to this project will be documented in this file.

## [2.0.0](https://github.com/pokujs/angular/compare/angular-v1.0.0...angular-v2.0.0) (2026-12-29)


### ⚠ BREAKING CHANGES

* The adapter now requires Poku 4.6.0 or later.

### Features

* use DOM 2 for assertion formatting and polling ([#6](https://github.com/pokujs/angular/issues/6)) ([d607f6a](https://github.com/pokujs/angular/commit/d607f6a8d009a7693972a2a9ec38da9af4adb9d1))

## [1.0.0] - 2026-10-22

### Added

- Initial release of `@pokujs/angular`
- `render()` for standalone Angular components with signal-input support
- `renderHook()` for injection-context testing
- `cleanup()` / `afterEach(cleanup)` integration
- `screen` lazy proxy for Testing Library queries
- Async `fireEvent` wrapper with automatic Angular change detection
- `angularTestingPlugin` Poku plugin with `happy-dom` and `jsdom` DOM adapters
- Signal input support via internal `applyValueToInputSignal` mechanism
- Angular 18–21 compatibility, isolated application runtimes, and scoped cleanup
- Fragment snapshots, debug helpers, live hook results, and error propagation
