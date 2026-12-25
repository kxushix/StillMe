---
paths:
  - "lib/**/bloc/**"
  - "test/**/bloc/**"
  - "lib/**/presentation/**"
---

# BLoC Engineering Rules

## 1. State Management Standard

Use `flutter_bloc` and the BLoC pattern.

Prefer Bloc over Cubit. Use a Cubit when the state transitions are simple and explicit events add nothing (for example, a toggle or a form field). No extra justification is needed in that case.

Do not use Provider, GetX, Riverpod or another state management solution without an explicit architectural reason and discussion.

## 2. Responsibilities

A BLoC must:
- Receive events.
- Coordinate business operations.
- Call domain-level dependencies.
- Convert results into UI states.
- Handle expected failures.
- Maintain predictable state transitions.

A BLoC must not:
- Access widgets or BuildContext.
- Perform direct HTTP requests.
- Access databases directly.
- Access platform channels directly.
- Contain UI rendering logic.
- Depend on concrete data-source implementations.
- Contain unrelated feature logic.

## 3. Events

- Events must represent meaningful actions or system occurrences.
- Use descriptive event names.
- Keep event payloads immutable.
- Avoid overly generic events.
- Avoid putting business logic inside event constructors.
- Consider duplicate and concurrent event delivery.
- Use appropriate event transformers when concurrency matters.

Do not assume events execute sequentially unless the implementation guarantees it.

Default transformers (from `bloc_concurrency`):
- `droppable()` for submit and save actions, so that repeated taps run once.
- `restartable()` for search and refresh, so that only the latest request wins.
- `sequential()` for writes that must keep their order.
- Default concurrent behavior only when overlap is harmless.

For each event, consider:
- Can it be triggered twice?
- Can it overlap with another event?
- Can an older response arrive after a newer one?
- Should the previous operation be cancelled, restarted, queued or ignored?

## 4. States

- States must be immutable.
- Use Equatable or the project's established equality approach.
- Avoid mutable collections.
- Prefer explicit state models.
- Avoid giant states with unrelated nullable fields.
- Do not represent every possible state using ambiguous booleans.

Handle:
- Initial state.
- Loading state.
- Success state.
- Empty state.
- Failure state.
- Partial success where relevant.

Do not force every feature into a single loading-success-error pattern if the feature has more complex behavior.

Preserve previously loaded data during refresh when appropriate.

## 5. Error Handling

- Never silently swallow exceptions.
- Convert infrastructure failures into meaningful domain failures.
- Show user-friendly errors at the presentation boundary.
- Keep technical details out of user-facing messages.
- Do not expose stack traces to users.
- Avoid broad catch blocks that hide programming errors.

Distinguish expected business failures from unexpected system failures.

## 6. Lifecycle and Resources

- Close subscriptions and controllers.
- Prevent stale asynchronous responses from overwriting newer state.
- Handle BLoC closure during asynchronous work.
- Avoid memory leaks.
- Avoid retaining large objects unnecessarily.

## 7. Testing

Every Bloc must test its initial state, success path and failure path.

Also test these where they apply to the feature: empty response, invalid input, multiple events, concurrent events, unexpected repository behavior.

Use `bloc_test` and `mocktail` when appropriate.

Tests must verify observable behavior, not private implementation details.

## 8. Code Organization

Keep BLoCs focused on a single cohesive feature responsibility.

Separate:
- Events.
- States.
- BLoC implementation.

Follow existing project naming and file organization.

Do not split every three lines into a helper method.

Do not create abstractions that make simple state transitions harder to understand.

## 9. Review Checklist

Before considering BLoC work complete, verify:

- [ ] Events represent meaningful actions.
- [ ] States are immutable.
- [ ] Dependencies are injected.
- [ ] No direct infrastructure access exists.
- [ ] Errors are handled.
- [ ] Concurrency has been considered.
- [ ] Resources are cleaned up.
- [ ] Tests cover important transitions.
- [ ] No unrelated responsibilities were added.
