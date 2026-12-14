---
name: principle-operable-unattended-loops
description: "Apply when you build, change, or operate an autonomous loop, driver, daemon, or long job. Ship it with one-command start, stop, pause, resume, status, and logs; make it reap its own stuck children and release their work; coordinate with other actors through durable signals re-read just before acting; and answer status with a fixed set of facts."
license: MIT
metadata:
  category: reliability
  summary: "A loop that runs without you needs controls, self-cleanup, explicit signals, and a status answer."
  when: "You build or run a loop, drain, or daemon, or someone asks for its status or ETA."
---

# Operable Unattended Loops

A loop that runs while nobody watches is a small production service. It needs
the same things a service needs: a way to start and stop it, a way to see what
it is doing, and a way to recover when one piece hangs. Build those with the
loop, not after the third time someone asks how to restart it.

**Why:** Without a control surface, every operation becomes a conversation.
The owner asks how to restart it, how to pause it, where the logs are, what the
ETA is, and each question is a round trip that a command would have removed.
Without self-supervision, one wedged child holds the only work slot for a day
while ready work queues behind it. Without explicit signals, two actors race:
a reviewer reads a half-finished head, a repair lands on a branch that was
already merged, a log tail matches the previous run's "done" line.

## The pattern

1. **Give it one command per verb.** `start`, `stop`, `pause`, `resume`,
   `status`, `logs`. One entry point, idempotent verbs, and a stop that
   removes its own stop or pause file so nobody deletes it by hand later.
2. **Supervise the children.** Put a time budget on each child process (agent,
   test runner, dev server). When a child goes idle or overruns, kill it,
   release the work item back to the queue, and record why. Processes the
   loop started are stopped by the loop, including servers left behind.
3. **Coordinate through durable state.** Use a lease, a handoff comment at the
   current head, a pause file, or a count of done lines taken before and after.
   Re-read that state right before any mutation, because it may have changed
   since the tick began. Never infer another actor's state from timing or from
   the last lines of a shared log.
4. **Make the status answer a contract.** Lead with: is it running, as which
   account or billing route, progress over the last window (items closed,
   percent complete), ETA, what is waiting on the human, and the exact command
   to tail it. If any of those is unknown, say so.
5. **Keep it alive on purpose.** If the host can sleep, the loop needs a
   keep-awake or a heartbeat in its log, so a sleeping machine does not look
   like a hung tick.

## Boundaries

**This is not a scheduler or a framework.** A shell script with a case
statement and a pid file meets the bar. The point is that the verbs exist and
are written down, not that they are elaborate.

**Supervision does not replace a fix.** Killing a stuck child keeps the queue
moving. Record each kill so the cause gets looked at, or the loop will quietly
spend its life restarting the same hang.

## The test

Ask a cold reader to pause the loop, see what it is doing, and resume it,
using only the README or the help output. They should succeed without asking
anything. Then wedge one child on purpose (a `sleep` longer than its budget)
and confirm the loop kills it, puts the item back, and picks up the next one.

## Where it comes from

A set of agent loops draining a task queue across several repositories. The
owner spent a large share of every session on operations: restart it, pause
all of them, what is the ETA, give me the tail command. One wedged run held the
single work slot for a day. Separate incidents came from loops reading each
other's state from log tails and timing instead of from a durable marker.
See also [Never block on the human](../principle-never-block-on-the-human/SKILL.md)
and [Every paid resource has a teardown](../principle-every-paid-resource-has-a-teardown/SKILL.md).
