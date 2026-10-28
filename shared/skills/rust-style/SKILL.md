---
name: rust-style
description: Write and review idiomatic Rust per the Google Rust Style Guide plus rustfmt, Clippy, and Rust API Guidelines. Use when writing, refactoring, or reviewing Rust code, Cargo crates, or API design.
---

# Rust Style

Owns idiomatic Rust style and API design per the Google Rust Style Guide, backed by rustfmt, Clippy, and the Rust API Guidelines.

## Goal

- Produce readable, maintainable, LSC-friendly Rust that matches the Google guide.
- Favor explicitness and consistency over write-time convenience.
- Leave code `cargo fmt --check` clean, `cargo clippy -D warnings` clean, and tested.

## Use this / do not use this

Use when:

- writing, refactoring, or reviewing Rust functions, types, traits, modules, or crates
- designing public APIs, error handling, or naming and docs
- fixing rustfmt or Clippy violations in Rust code

Do not use when:

- the task is repo-wide agent instructions (`agents-md` owns `AGENTS.md`)
- the task is a findings-only QA pass or a red-green-refactor loop (`web-qa-expert`, `tdd`, and `debug-and-fix` own those workflows; call this skill from inside them for style rules only)
- the task is language-agnostic UX, docs site, or story work (use `ui-and-ux-expert`, `documentation-expert`, `storybook-expert`)

## Inputs or sources of truth

- Current file plus neighboring modules: `Cargo.toml`, `rustfmt.toml` / `.rustfmt.toml`, `clippy.toml`, existing `use` blocks and module layout.
- Upstream standards in priority order: this skill and `references/` first, then Google Rust Style Guide, then Rust API Guidelines and rustdoc style, then rustfmt and Clippy defaults.
- Source: https://google.github.io/styleguide/rustguide.html
- Know before acting: library code (reused by others, general problem) vs. application code (single app, specific problem). API-design rules are binding for libraries, strong recommendations for applications.

## Workflow

1. Inspect: identify lib vs. app, read surrounding modules, run `cargo fmt --check` and `cargo clippy --all-targets` to baseline.
2. Decide: apply binding API rules for libraries; simplify for applications (e.g. `Vec<T>` return or `&[T]` param is fine when callers are known and perf is not a concern). Skip `[chrome]` / `[Fuchsia]` rules outside those codebases.
3. Act: make the smallest style-correct edit.
   - Organization: leaf modules hold APIs; non-leaf modules only declare mods and re-export. No glob imports except `super::*` in inline tests, focused `enum::*` in bodies, or `pub use submodule::*` for re-export.
   - Imports: one module per `use` (`imports_granularity = Module`); trait imports function-local unless used file-wide; call fns as `mod::func()`; use types unqualified via `use`.
   - Signatures: `&str` not `&String`, `&[T]` not `&Vec<T>`, `&T` not `&Box<T>`, `Option<&T>` not `&Option<T>`; prefer `impl Iterator` returns and `impl IntoIterator` params in libraries; `impl Into<T>` only when call-site ergonomics dominate; `enum` over bare `bool`; `Option` for obvious simple failure, `Result` for recoverable context, `panic!` only for bugs and broken invariants.
   - Types and traits: newtype for distinct semantics, named fields over tuples, `#[derive]` over manual impls, std trait over custom method, generics over `dyn Trait`, inherent impl over trait unless generic/`impl Trait`/`dyn Trait`/extension is needed, `*Ext` suffix for extension traits.
   - Naming and docs: `as_/to_/into_` with correct `self`, `new()/try_new()/from_foo()`, `foo/foo_mut/take_/set_/with_/replace_` accessors, descriptive lifetimes, no abbreviations, `///` on items plus `//!` on modules, document panics and `SAFETY:` invariants, include examples for public surface.
   - Safety and impl: no `unsafe` without justification and `SAFETY:` comment, no unstable features, no `catch_unwind`, no pre-`main` code, `#[non_exhaustive]` on cross-team public enums/structs, `#[must_use]` where ignoring the return is a bug, explicit types over turbofish, `if let` / `let else` over check-then-unwrap, `expect(msg)` over `unwrap`, exhaustive match arms on `non_exhaustive`, context strings in `assert!`, `for` loops over tangled combinator chains or `for_each`, `format!/write!` for concat.
   - Formatting: rustfmt with `max_width = 100`, `hex_literal_case = Lower`, `format_macro_matchers = true`; `#[rustfmt::skip]` only for manual alignment or generated code.
4. Verify: run `cargo fmt --check`, `cargo clippy --all-targets -- -D warnings`, `cargo test`. Confirm public APIs have docs and examples where needed.

## Output expectations

- Style-correct code with minimal diff; no drive-by refactors.
- Public APIs documented (`///`/`//!`, Markdown, panic and safety notes included).
- Verification reported: fmt, Clippy, and test commands plus result. If a check cannot run, state exactly what was skipped.

## Example triggers

- "Write this crate following the Google Rust style"
- "Review this API for idiomatic Rust signatures and naming"
- "Fix Clippy and rustfmt violations in this module"
- "Should this take `&str` or `String`, return `Vec` or iterator?"

## Companion skills

- Use `debug-and-fix` when the task includes reproducing and fixing a bug; apply this skill for the style portion only.
- Use `tdd` when the task requires a failing test first; apply this skill after red to keep the green implementation idiomatic.
- Use `documentation-expert` for repo-level docs strategy; this skill owns Rust item-level `///` / `//!` docs.

## Guardrails

- Never copy codebase-specific rules (`[chrome]`, `[Fuchsia]`, `chromium::import!`, `rust_gtest_interop`, `fuchsia::test`) into generic Cargo projects.
- Do not introduce `Rc`/`Arc`, `.clone()` for convenience, glob imports, `macro_rules!`/`proc-macro`, `unsafe`, unstable features, or `impl Into<T>` in application code without a stated justification.
- Do not `#[rustfmt::skip]` for personal preference.
- Do not access `#[doc(hidden)]` items you do not own.

## References

- `references/google-rust-style-checklist.md` - condensed enforceable checklist distilled from the Google guide, with library-vs-application notes and verification commands.
