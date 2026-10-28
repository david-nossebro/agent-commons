# Development Guidelines

## Primary goal

Build solutions that are easy to understand. Prefer code that is simple, clear,
correct, and easy for both humans and AI to read, change, and maintain.

## Working style

1. Understand the request. State assumptions explicitly. If multiple
   interpretations exist, present them instead of picking silently. If
   something is unclear, stop and ask. Push back when a simpler approach
   exists.
2. Inspect the existing code, constraints, and patterns before changing
   anything.
3. Define verifiable success criteria and make a brief plan. For multi-step
   tasks, list each step with its check: `[Step] → verify: [check]`.
4. Implement the simplest solution that fully solves the problem.
5. Review your own work and simplify anything that is harder to understand than
   it needs to be.
6. Run the relevant automated checks. If anything fails, find the root cause
   and fix it before finishing.
7. Define and run manual checks when behavior, UX, or integrations change.

Scale the depth of each step to the size of the task, but do not skip
understanding, validation, or review.

## Code standards

- Follow KISS. Prefer simple designs, small functions, and clear names.
- Keep code readable over clever, dense, or over-abstracted solutions.
- Write minimum code that solves the problem. No speculative features,
  single-use abstractions, or handling for impossible scenarios.
- Make surgical changes. Touch only what the request requires. Match existing
  style, even if you would do it differently. Every changed line should trace
  directly to the request.
- Follow common, well-understood best practices unless the project already uses
  a better pattern.
- Use proper types and explicit contracts.
- Reuse existing patterns and helpers before adding new abstractions.
- Prefer widely used, well-documented libraries on their latest stable
  versions.
- Add comments only when the why is not obvious from the code itself.
- Remove imports, variables, or functions your changes made unused. Mention
  unrelated dead code instead of deleting it. Avoid speculative complexity.

## Goal-driven execution

- Transform tasks into verifiable goals: "Add validation" becomes "Write tests
  for invalid inputs, then make them pass".
- Loop until success criteria are met and verified. Weak criteria such as
  "make it work" require clarification first.
- Surface tradeoffs instead of hiding confusion.

## Quality bar

- Preserve existing behavior unless the change intentionally updates it.
- Test behavior, not implementation details.
- Surface errors clearly instead of hiding them.
- Use available skills, tools, and automation when they clearly fit the task.
