---
paths:
  - "test/**"
  - "integration_test/**"
---

# Testing and Quality Engineering Rules

## 1. Testing Philosophy

Tests are a core part of implementation.

Do not treat testing as optional cleanup.

Test observable behavior and business requirements.

Do not write tests only to increase coverage numbers.

## 2. Testing Layers

Use the appropriate testing level.

### Unit Tests
Test:
- Business rules.
- Entities and value objects.
- Use cases.
- Validators.
- Mappers.
- Utility functions.
- Complex calculations.

### Repository Tests
Test:
- Successful data retrieval.
- Failed requests.
- Invalid responses.
- Serialization.
- Data-source selection.
- Local and remote behavior.
- Error mapping.

### BLoC Tests
Use `bloc_test` where appropriate.

Test:
- Initial state.
- Event-to-state transitions.
- Success.
- Failure.
- Empty data.
- Invalid input.
- Duplicate events.
- Relevant concurrency scenarios.

### Widget Tests
Test:
- Rendering.
- User interactions.
- Loading states.
- Empty states.
- Error states.
- Navigation behavior.
- Accessibility-relevant behavior.

### Integration Tests
Use integration tests for critical end-to-end workflows.

Test actual integration boundaries when possible.

Do not mock everything in an integration test.

## 3. Edge-Case Testing

Test the 3-5 edge cases listed in the feature plan (see CLAUDE.md §8). Typical ones: missing or invalid data, boundary values, duplicate actions, permission denied or revoked, process termination, offline, stale data.

Do not add irrelevant edge-case tests simply to satisfy a checklist.

## 4. Test Quality

Tests must be:
- Deterministic.
- Independent.
- Readable.
- Repeatable.
- Focused.
- Maintainable.

Avoid:
- Arbitrary delays.
- Real network dependencies in unit tests.
- Shared mutable state between tests.
- Assertions against private implementation details.
- Excessive mocking.
- Tests that pass regardless of the actual result.

Use fakes when they provide a simpler and more reliable test than extensive mocks.

## 5. Test Naming

Test names must describe behavior.

Prefer:
- "emits loading and success when goals are loaded"
- "returns validation failure for an invalid target"
- "preserves existing data when refresh fails"

Avoid vague names such as:
- "test bloc"
- "works correctly"
- "should pass"

## 6. Coverage

Coverage is a diagnostic tool, not proof of correctness.

Prioritize:
- Critical business rules.
- Data integrity.
- Security-sensitive behavior.
- Complex state transitions.
- Platform boundaries.
- Failure handling.

The project requires 100% coverage, but the measurement counts only files that the tests import. A file without any test is not counted. So 100% does not prove that every file is tested.

## 7. Before Completing a Feature

Run relevant checks:

- `fvm dart format .`
- `fvm flutter analyze`
- Tests:
  - People run `fvm flutter test`.
  - Claude runs the Very Good CLI MCP `test` tool. The VGV plugin hook blocks `flutter test` in the shell.
  - The MCP tool uses the `flutter` on PATH, not FVM. Before you trust its result, make sure `flutter --version` agrees with `.fvmrc`.

Run targeted tests during development.

Run the complete test suite before declaring the feature complete when practical.

Report:
- Tests executed.
- Tests passed.
- Tests failed.
- Checks not executed.
- Known limitations.

Never claim success without execution evidence.
