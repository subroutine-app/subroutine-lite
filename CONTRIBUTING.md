# Contributing to Subroutine

Subroutine is an early alpha maintained by one person, so the most useful help
right now is evidence about how it behaves in real use.

## Ways to help

- **Report a bug.** Use the
  [bug report form](https://github.com/subroutine-app/subroutine-lite/issues/new?template=bug_report.yml).
  Reproducible steps matter more than anything else.
- **Describe a workflow that's hard.** Use the
  [workflow form](https://github.com/subroutine-app/subroutine-lite/issues/new?template=feature_request.yml).
  Explain the situation and where it gets difficult, not only the control
  you'd like added.
- **Build it and try it.** See [Building from source](README.md#building-from-source).
  The first build on a new platform is worth reporting even if it succeeds.

Issues are public. Redact private task content and never post credentials,
tokens or email addresses.

## Before writing code

Open an issue before starting a large pull request. Scheduling behavior and
navigation are still changing, and an issue first means nobody's work gets
thrown away. Small fixes are welcome without an issue.

Read these first, because they explain why the app works the way it does:

- [`docs/DESIGN.md`](docs/DESIGN.md) covers the core model and its reasoning.
- [`.agents/skills/subroutine-ux-principles`](.agents/skills/subroutine-ux-principles/SKILL.md)
  covers the interface principles: show only what is useful now, prefer direct
  in-place input, and don't fill quiet states.

One rule matters more than the others. The app must not imply it knows things
it doesn't. Scheduling works from explicit constraints, and UI copy must not
suggest the app predicts the user's intentions, mood or energy.

## Pull requests

- `cargo test --workspace` must pass. CI runs it on Linux and macOS.
- Run `cargo fmt` on the files you change.
- Prefer types and explicit states over comments and defensive checks.
- Add tests where they protect real behavior: parsing, scheduling edge
  cases and regressions.

UI changes need a before/after screenshot in the pull request description.

## License

Subroutine is licensed under [GPL-3.0-or-later](LICENSE). By submitting a
contribution, you agree that it is licensed under the same terms.
