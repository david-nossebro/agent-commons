# Google Rust Style Checklist (distilled)

Source: https://google.github.io/styleguide/rustguide.html
Also follow: https://doc.rust-lang.org/nightly/style-guide/ and https://rust-lang.github.io/api-guidelines/
This file distills the enforceable rules. The Guide wins on direct conflict.

## 0. How to apply the Guide

- Priority: Google guide > Rust API Guidelines > rustfmt/Clippy defaults.
- Library code (general, reused): API-design rules are binding.
- Application code (single app, specific): API-design rules are strong recommendations; prefer simplicity over generality. Examples: returning `Vec<T>`, taking `&[T]`, skipping `impl Into<T>` are acceptable when callers are known.
- Goal order: readability and maintainability first, LSC/tooling friendliness second, write-time convenience last.
- Ignore `[chrome]`, `[Fuchsia]`, `chromium::import!`, `rust_gtest_interop`, `fuchsia::test`, `fuchsia_sync::Mutex`, no-async/no-thread rules unless working in those codebases.

## 1. Code organization

- One abstraction per crate when possible; split large crates before nesting subdirectories.
- Non-leaf module: only `mod` declarations and re-exports. Real code lives in leaf modules.
- Name file and leaf module after the primary item (`foo.rs` / `mod foo` for `Foo`).
- Re-export from the root to keep submodules an implementation detail.
- No glob imports, except: `use super::*` in inline test modules; `use Enum::*` inside bodies focused on that enum; `pub use submodule::*` for re-export; private merge of a split C++ namespace (never public). No new preludes; third-party preludes need reviewer approval.
- One module per `use` (`imports_granularity = Module`): `use foo::bar::{Bar, Baz};` is good; `use foo::{Foo, bar::Bar};` is bad.
- Trait imports: function-local by default; module scope only when used throughout the file.
- Free functions: `use std::mem;` then `mem::transmute(x)`, not `use std::mem::transmute;` then bare `transmute(x)`. Exception: sufficiently unique names, small single-purpose crates, or collision-prone module names.
- Types and traits: import and use unqualified (`Regex`, not `regex::Regex`). Qualify or rename (`io::Error`, `IoError`) only to resolve ambiguity; groups like compiler HIR and macro-generated code are exempt.

## 2. Formatting (rustfmt)

- Run the codebase formatter; default `max_width = 100`, `hex_literal_case = Lower`, `format_macro_matchers = true`.
- `#[rustfmt::skip]` only for deliberate manual alignment (tables, matrices) or generated code. Never for personal taste.

## 3. Ownership and borrowing

- Avoid `Rc`/`Arc`; use unique ownership and borrowing unless shared ownership is genuinely simpler to write and maintain.
- Avoid `.clone()` as a substitute for borrowing. Clone only for a real deep copy need. Cloning `Rc`/`Arc` itself is fine.

## 4. Function signatures

- Borrowed immutable input: `&T` (not `&Box<T>`), `&[T]` (not `&Vec<T>`), `&str` (not `&String`), `Option<&T>` (not `&Option<T>`). Covers Clippy `borrowed_box`, `ptr_arg`.
- Library returns: prefer `impl Iterator` / concrete iterator over `Vec<T>`. Return `Vec<T>` when callers will collect anyway, random indexing is needed, the fn builds a `Vec` naturally, it already holds a `Vec`, or its purpose is constructing a collection. Application code may return `Vec<T>` for simplicity.
- Library params: accept `impl IntoIterator` when you only iterate. Application code may take `&[T]` for simplicity.
- `impl Into<T>`: library-only, and only when call-site ergonomics clearly win despite generics cost. Almost never in application code.
- `enum` over bare `bool` when the meaning at the call site is unclear; otherwise add an inline `/* purpose */` comment on the `bool`.
- Errors: `Option` for simple obvious failure (overflow, lookup miss); `Result` for recoverable failure with context (IO, parse with reason); `panic!`/`expect` only for bugs and violated invariants. Tests and dev CLIs may panic more freely; some codebases ban panics entirely.

## 5. Types

- Newtype (`struct Meters(f64)`) over `type` alias when semantics differ, an API is warranted, the repr may change, or mix-ups are likely (e.g. `Day` vs `Month`).
- Named fields over tuples; tuple indexing (`.0`) confuses fast. Exception: single-field newtypes and very local tuples.

## 6. Traits

- Implement the std trait instead of a lookalike custom method (`FromStr`, not `fn from_str`). Both method and impl may coexist for discoverability. Check Clippy `should_implement_trait`.
- `#[derive]` over manual impls.
- Generics (`T: Trait` / `impl Trait`) over `dyn Trait` in libraries for inlining and object-safety; `dyn Trait` only when code size matters.
- New trait only for: generic bounds, `impl Trait` / `dyn Trait` surface, or extension traits. Otherwise use an inherent impl. Never a trait just to organize code.
- Extension trait (adds methods to a foreign type): suffix `*Ext` (`ForeignTypeExt`), owned by the type owner when possible.
- Common impls: `Clone` for most types (except external resources); `Copy` when clearly stable; `Default` when `new()` or a default state exists (check `new_without_default`); `PartialEq` before `Eq`, `PartialOrd` before `Ord`; map keys get `Hash + Eq`, plus `Ord` when totally ordered; public-field types consider forwarding subfield traits; error types prefer `Copy` when possible.
- Important `From` impl gets an explicit constructor too (`new`, `new_with_foo`, `from_foo`, `try_new` for `Result`).
- Options bag (all-public-fields struct): implement `Default` for `..Default::default()` updates.
- Expected sets together: `len()` with `is_empty()` (check `len_without_is_empty`).

## 7. Macros

- Preference: plain functions/types/traits > `macro_rules!` > genrule/other codegen > `proc_macro`.
- Macros hurt IDEs, search, and LSCs; use only when the benefit outweighs dialect cost.

## 8. Naming

- Methods follow std style: `as_()` borrows, `to_()` copies, `into_()` moves (check `wrong_self_convention`). See also Comprehensive Rust naming conventions.
- Lifetimes: descriptive names for type lifetimes; `'_` where it works; 1-2 short locals (`'a`) only for input-output relations or HRTB.
- Generics: short indicative name (`T`, `U` for unconstrained like `Vec<T>`).
- Extension traits: `*Ext`.
- Constructors: `new()` / `new_with_foo()`; `try_new()` when returning `Result`; value-to-value conversions get `from_foo()` plus `From`.
- Getters/setters: `foo()` shared ref, `foo_mut()` mut ref, `take_foo()` clears and returns old, `set_foo(v)` takes by value, `replace_foo(v)` sets and returns old, `with_foo(|v| ...)` / `with_mut_foo` closure accessors (good for `Mutex`/`RefCell` guards or validated mutation; forward closure return).
- No abbreviations beyond Wikipedia-common or reviewer-agreed unambiguous ones (e.g. `IpAddr`). Never delete letters to shorten.

## 9. Documentation

- Public APIs get doc comments; consider `missing_docs` lint.
- `///` on items, `//!` at module/crate top, Markdown, capitalization and punctuation.
- Document panic cases, `SAFETY:` invariants for unsafe, and include examples somewhere per crate surface.
- `//` for impl comments, TODOs, dead code notes. Mixing `///` and `//` on one item is encouraged when both audiences exist.
- Say something the code does not; omit trivial repeats (`/// Removes an element.`) with an `allow` instead. Enum variants may skip docs when self-explanatory.

## 10. Unsafe and restricted features

- No `unsafe` without proof no safe equivalent exists. Isolate it behind a safe abstraction, ideally its own small crate. Every unsafe block gets `SAFETY:` rationale plus a technical justification (why not safe; benchmarks if perf).
- No unstable features (outside approved Android-embedded, Chrome-arbiter, or Fuchsia lists).
- No `panic::catch_unwind` in first-party code (defense-in-depth at unwind-capable entry points only, never relied upon; never in abort contexts like Chrome/Android/Fuchsia).
- No code before `main()` (e.g. `ctor`).
- No `#[doc(hidden)]` use on items you do not own.
- `const fn`: public only when it will stay `const` or you will migrate callers.
- No operator overloading for non-math sugar.
- Cross-team public `enum`: `#[non_exhaustive]` unless the domain is fixed (e.g. `Color`), boolean-like, or you will fix breakage via LSC (check `exhaustive_enums`). Same for public struct with public fields unless fields are fixed or you need FRU syntax (`..Default::default()`).
- `#[must_use]` on pure functions and on functions/types where ignoring the return is a bug (`Result` already covers its functions).

## 11. Implementation habits

- Explicit types on bindings so readers can infer without tooling; prefer annotations on `let` over turbofish (use `_` when the compiler forces turbofish). Always annotate `.into()`/`.parse()` results and complex iterator chains.
- `if let Some(v) = opt` / `let ... else` over `is_some()` + `unwrap()`.
- `expect("why this cannot fail")` over `unwrap()`.
- Match on `non_exhaustive` exhaustively: list known variants plus `Variant | _` or use `if let` for single-variant interest. Enable `non_exhaustive_omitted_patterns`.
- `assert!(cond, "context: why it holds, misuse vs bug, values")`; never repeat the condition as the message.
- Short purposeful combinators (e.g. `.any()`) are good; long stateful chains, chains built in a `for` header, and `for_each` usually belong in a `for` loop with a named intermediate (`let urgent_bugs = ...; for bug in urgent_bugs`).
- `format!`/`write!` for 3+ string concat or literal substitution; never ad-hoc templating via `replace` or `+` chains.

## 12. Verify

- `cargo fmt --check`
- `cargo clippy --all-targets -- -D warnings`
- `cargo test`
- Docs build cleanly (`cargo doc --no-deps` when docs changed).
