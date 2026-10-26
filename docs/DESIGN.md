# Design decisions

This file records the reasoning behind Subroutine's core model, so it lives
next to the code it constrains. Two posts give the longer argument:

- [Task management and autism](https://subroutineapp.com/blog/task-managers-autism/)
- [Plans that survive reality](https://subroutineapp.com/blog/plans-that-survive-reality/)

The [Guide](https://subroutineapp.com/guide/) is the authority on current
behavior. When this file and the Guide disagree, the Guide wins and this file
needs updating.

## The problem

Task managers remember tasks, but they leave the management to the user. Each
new task adds hidden decisions: where it belongs, how important it is, how long
it takes, when to do it, and when to update the plan. When the day goes wrong,
the app reports overdue items, and the user must repair the plan just when they
have the least capacity. For people with executive dysfunction, this upkeep is
often why the system gets abandoned.

The guiding idea is that **the task manager should do more of the task
management**. Subroutine should not become another planning job.

## Decisions

### Actions and events are different things on one Timeline

An event is something happening at a particular time. An action is something
to do. Calendars make both look equally rigid, and to-do lists hide how work
relates to available time. Subroutine shows both on the same Timeline but
keeps them distinct. Fixed commitments stay fixed, and flexible work stays
flexible unless it is **pinned**. Events can be blocking or non-blocking, so
only commitments that really occupy time reserve space.

### Commitment is explicit: Queue vs. Unqueued

Queueing an action means "I intend to do this," and it gives the action real
space in the schedule. Unqueued actions are kept but make no claim on your
time. (Earlier posts call this library the *Backlog*.) Queue membership and
having a scheduled time are separate properties. Unscheduled queued actions
are a normal state, not an error.

This keeps the full set of possible work away from the plan. The user decides
*whether* to do something, and the scheduler handles *when*.

### "Next" is computed from explicit constraints, not inferred

The scheduler places queued actions using their durations, work already
queued, pinned actions and blocking events. Focus shows the eligible queued
actions and advances as they are completed. Subroutine does not learn your
behavior, read your mood or predict your energy, and the app must not suggest
otherwise.

Any future intelligence must keep that property. The reasons for an ordering
should be understandable, and the user can always override the result.

### Re-planning is an explicit refresh

A refresh moves overdue flexible actions forward from the present moment and
leaves fixed commitments in place. A missed block should be recoverable and
should not make the rest of the plan wrong. For now, rescheduling happens only
when you ask for it, not as continuous background optimization, so the plan
does not change without you seeing it happen.

### Batches record a decision already made

Sometimes the user has already decided what to do. A batch means "these
actions, in this order, starting now." The actions are placed back to back
around fixed commitments, and flexible work in the way moves later. The
scheduler catches up with the decision and does not second-guess it.

### Show only what is useful now

The interface should reduce what the user has to process. That means direct
manipulation over instructions, quiet empty states, and no filler. The working
principles are in
[`.agents/skills/subroutine-ux-principles`](../.agents/skills/subroutine-ux-principles/SKILL.md).

## Not decided yet

The posts describe dependency-aware ordering and context-aware eligibility,
based on place, tools, people or capacity, as directions. They are not
current features. If they ship, they should cut a large backlog down to a few
sensible options while staying explainable and overridable.
