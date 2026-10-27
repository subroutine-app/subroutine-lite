# Subroutine Lite

[![CI](https://github.com/subroutine-app/subroutine-lite/actions/workflows/ci.yml/badge.svg)](https://github.com/subroutine-app/subroutine-lite/actions/workflows/ci.yml)
[![License: GPL-3.0-or-later](https://img.shields.io/badge/license-GPL--3.0--or--later-blue)](LICENSE)
[![Status: alpha](https://img.shields.io/badge/status-alpha-orange)](https://subroutineapp.com/project/)
[![Subroutine](https://img.shields.io/endpoint?url=https://raw.githubusercontent.com/subroutine-app/subroutine-lite/main/assets/badge/lite.json)](https://subroutineapp.com)

Subroutine Lite is a desktop planner for people who find the *management* part of
task management exhausting, especially autistic and ADHD people dealing with
decision fatigue and executive dysfunction. It puts flexible actions and fixed
events on one Timeline. It schedules the actions you choose to queue around
your fixed commitments. When the day changes, one explicit refresh moves the
overdue flexible work forward.

It works only from the times and constraints you give it. It does not track
your mood, predict your energy or guess your intentions. Focus mode narrows the
view to what you have queued. It does not claim to know what is best for you.

> **Subroutine Lite** is the public, non-AI edition, with a cream-on-brick icon.
> **Subroutine** is a separate private downstream edition with AI integrations
> and a brick-on-cream icon. Its features, data and deployment are separate.

## Status

**Alpha, in active development.** There are no published releases or
installers yet. The first public beta is planned for macOS and Windows. Linux
works for source development. See [Download](https://subroutineapp.com/download/)
for current availability.

Features, storage and scheduling behavior are still changing. Do not make an
alpha build your only record of important work.

## What it does

| Concept | In short |
| --- | --- |
| [Timeline](https://subroutineapp.com/guide/#timeline) | Actions and events against time. Pinned actions and blocking events stay put while flexible actions move around them. |
| [Queue and Upcoming](https://subroutineapp.com/guide/#upcoming-and-the-queue) | Queue the actions you commit to, and the scheduler finds each one a slot. Upcoming is the agenda of what's ahead. |
| [Unqueued and Unscheduled](https://subroutineapp.com/guide/#unqueued-and-unscheduled) | Work worth keeping that isn't in today's plan, and queued work without a time. |
| [Focus](https://subroutineapp.com/guide/#focus) | A narrow view of the queued actions eligible now, which advances as you complete them. |
| [Routines and saved items](https://subroutineapp.com/guide/#routines-and-saved-items) | Reusable step sequences, plus action and event templates. |

The [Guide](https://subroutineapp.com/guide/) covers each of these and a small
planning workflow.

## Building from source

You need [Rust](https://rustup.rs) 1.97 or newer and the native build tools for
your platform. The helper scripts use [Nushell](https://www.nushell.sh).

```sh
git clone https://github.com/subroutine-app/subroutine-lite
cd subroutine-lite
nu run.nu                       # build and launch the desktop app (release)
# or, without Nushell:
cargo run --release -p desktop
```

On Debian or Ubuntu, the desktop UI also needs these packages:

```sh
sudo apt-get install libasound2-dev libegl1-mesa-dev libfontconfig1-dev \
  libudev-dev libvulkan-dev libwayland-dev libx11-dev libx11-xcb-dev \
  libxcb-randr0-dev libxcb-xfixes0-dev libxcb1-dev libxkbcommon-x11-dev
```

Run the tests with `cargo test --workspace`.

`nu install.nu` builds and installs a platform package plus the `sr` command-line
tool. Packaging has extra requirements (Xcode on macOS; Visual Studio C++
tools, the Windows SDK and Inno Setup on Windows). Local macOS bundles are
ad-hoc signed and Windows installers are unsigned. Read the scripts in
[`script/`](script) before running them.

## Repository layout

| Path | Contents |
| --- | --- |
| `crates/desktop` | The desktop app, built on [GPUI Box](https://github.com/subroutine-app/gpui-box) |
| `crates/core` | Domain model: actions, events, queue, batches, recurrence |
| `crates/parser` | Quick-entry text parser |
| `crates/local-store` | Local storage |
| `crates/import` | Calendar and task imports |
| `crates/holidays` | Generated public-holiday data |
| `crates/cli` | The `sr` command-line tool |
| `crates/server`, `crates/auth` | Sync server and authentication |
| `android/` | Experimental Android and Wear OS work, not a release target yet |

## Background and design

- [Task management and autism](https://subroutineapp.com/blog/task-managers-autism/)
  covers why ordinary task managers leave the management to you.
- [Plans that survive reality](https://subroutineapp.com/blog/plans-that-survive-reality/)
  covers how the Timeline and Queue reduce re-planning.
- [`docs/DESIGN.md`](docs/DESIGN.md) summarizes the design decisions behind the code.

## Contributing and feedback

Bug reports and workflow descriptions are the most useful help right now. Use
the [issue forms](https://github.com/subroutine-app/subroutine-lite/issues/new/choose),
and read [CONTRIBUTING.md](CONTRIBUTING.md) before opening a pull request.

## License

[GPL-3.0-or-later](LICENSE).
