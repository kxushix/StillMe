---
paths:
  - "lib/features/*/data/**"
  - "lib/features/*/domain/**"
  - "lib/core/**"
  - "lib/app/di/**"
  - "test/features/*/data/**"
  - "test/features/*/domain/**"
---

# Data Layer and Clean Architecture Rules

## 1. Dependency Direction

Follow Clean Architecture.

The dependency direction must point inward:

Presentation → Domain ← Data

Domain must not depend on:
- Flutter.
- HTTP clients.
- Database libraries.
- Firebase.
- Platform-specific APIs.
- Concrete repository implementations.

Infrastructure details must remain outside the domain layer.

## 2. Domain Layer

The domain layer contains:
- Business entities.
- Repository contracts.
- Business rules.
- Use cases when they provide meaningful value.
- Domain-level failures and value objects where appropriate.

Rules:
- Keep domain logic independent of infrastructure.
- Avoid framework annotations.
- Avoid serialization logic in domain entities.
- Keep entities immutable.
- Use meaningful types.
- Enforce important business invariants.

Do not create a use case for every single repository method automatically.

Create use cases when they encapsulate:
- Multi-step business operations.
- Important business rules.
- Reusable business workflows.
- Orchestration across multiple dependencies.

## 3. Data Layer

The data layer contains:
- Repository implementations.
- Data sources.
- API clients.
- Database access.
- DTOs and serialization.
- Mappers.

Rules:
- Keep API and database models separate from domain entities.
- Convert external data into domain representations.
- Keep serialization outside business entities.
- Handle malformed and missing external data.
- Do not leak raw HTTP responses into the domain layer.
- Do not let UI widgets access data sources.

## 4. Repository Design

Repository interfaces belong in the domain layer.

Repository implementations belong in the data layer.

Repositories should:
- Provide a stable contract.
- Hide infrastructure details.
- Coordinate appropriate data sources.
- Return meaningful domain results.
- Handle data-source failures.
- Avoid exposing implementation-specific objects.

Do not create repositories that merely wrap another repository without adding value.

Do not create generic repository abstractions without a concrete need.

## 5. Data Sources

Separate data sources by responsibility.

Examples:
- Remote data source.
- Local database data source.
- Secure storage data source.
- Platform data source.

A data source should focus on communicating with its underlying system.

Do not put application business rules inside data sources.

## 6. Error Handling

Handle:
- Network unavailable.
- Timeout.
- Server errors.
- Invalid responses.
- Serialization failures.
- Missing records.
- Database failures.
- Permission failures.
- Corrupt local data.
- Concurrent writes.
- Unexpected platform responses.

Do not return fake successful data when an operation fails.

Preserve useful diagnostic context without leaking sensitive information.

### Error flow (project convention)

| Layer | Does | Never does |
|---|---|---|
| Data source | Throws a subtype of `AppException` (`core/errors/exceptions/`) for expected failures. | Returns `null` or fake data to signal a failure. |
| Repository implementation | Catches `AppException` subtypes and returns `Err(SomeFailure)`. Returns `Ok(value)` on success. Return type: `Future<Result<T>>` (`core/common/result.dart`). | Catches `Error` (programming bugs such as `TypeError`), or uses `catch (_)` without a type. |
| Bloc | Uses an exhaustive `switch` on `Ok` / `Err` and emits states. | Uses `try`/`catch` around repository calls. |
| Widget | Shows a localized message for each `Failure` type. | Shows `Failure.message`, exception text or stack traces. |

- Put a failure that belongs to one feature in that feature's `domain/` folder. It extends `Failure`. Put only cross-feature failures in `core/errors/failures/`.
- `Failure.message` is for developers and logs, and must not hold private data.
- The domain layer may import `core/common/result.dart` and `core/errors/`. They are pure Dart. Keep them free of Flutter imports.
- A use case is not necessary to use `Result`. A Bloc can call a repository directly.

## 7. Dependency Injection

Use constructor injection.

Use the project's established dependency injection solution.

If `get_it` is used:
- Register dependencies in a central composition root.
- Keep registration organized by feature or module where appropriate.
- Use appropriate lifetimes.
- Avoid accessing GetIt directly throughout business logic.
- Avoid hidden dependencies.

Do not introduce a dependency injection abstraction on top of an existing working solution without a clear benefit.

## 8. Data Consistency

Consider:
- Duplicate writes.
- Partial failures.
- App termination during writes.
- Concurrent updates.
- Retry behavior.
- Transaction boundaries.
- Cache invalidation.
- Offline modifications.
- Data migration.
- Schema changes.

Do not assume that a successful UI action means the data was permanently saved.

For important operations, define what happens when the operation partially succeeds.

## 9. Performance

- Avoid unnecessary database reads.
- Avoid loading unbounded datasets.
- Use pagination when appropriate.
- Use indexes for actual query patterns.
- Avoid expensive mapping in frequently executed UI paths.
- Use caching only with a defined invalidation strategy.
- Profile before optimizing.

## 10. Review Checklist

- [ ] Dependency direction is correct.
- [ ] Domain is infrastructure-independent.
- [ ] Repository contracts are in the correct layer.
- [ ] DTOs do not leak into presentation.
- [ ] Errors are represented meaningfully.
- [ ] Data consistency is considered.
- [ ] Dependencies are injected.
- [ ] No unnecessary abstraction exists.
- [ ] Important data operations are tested.
