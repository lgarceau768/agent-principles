---
name: principle-every-paid-resource-has-a-teardown
description: "Apply when an agent starts anything billed by the hour or token: a GPU host, a notebook space, an endpoint, a cluster, a domain, or an unattended agent run. Put the stop step in the same plan, set idle auto-terminate before launch, watch cost read-only, tear down in the same session, and confirm which billing route an unattended run will use."
license: MIT
metadata:
  category: reliability
  summary: "Anything that bills gets its stop step planned at launch and run before you leave."
  when: "You are about to launch a cloud resource or a long unattended run that costs money."
---

# Every Paid Resource Has a Teardown

The plan that starts a billed resource also stops it. The stop step is written
before launch, the idle shutdown is set before launch, and the teardown runs in
the same session that started the thing. An agent offers the teardown without
being asked.

**Why:** Billed resources do not care that the work is finished. An endpoint
left serving, a notebook space left open, or a cluster waiting on a step bills
overnight, and the person only finds out when they remember to ask. A second,
quieter leak is the billing route: an unattended agent session can pick up an
environment variable or config that sends it to a metered provider instead of
the flat plan the owner expected, and run that way for days.

## The pattern

1. **Write the stop step next to the start step.** The command that tears the
   resource down goes in the plan, the runbook, and the final report, with the
   resource's id filled in.
2. **Set the automatic stop before launch.** Idle shutdown, auto-terminate when
   the job ends, a max instance count, a spend cap where the platform has one.
   If a failure needs inspecting, exempt that one resource by name and note
   when the exemption ends.
3. **Watch it read-only.** Poll status and cost with read-only calls, and
   report progress without being asked. Do not stand up write access just to
   watch.
4. **Tear down in the same session.** When the work is done, or before the
   credentials expire, stop it, then list what is still running to confirm.
   Keep this habit even when the owner says there is no budget limit.
5. **Pin the billing route for unattended runs.** Before starting or
   restarting a loop or headless session, check which credential and billing
   path it will use. Force the intended one by stripping the competing
   environment variables and config in the launcher, then print the route in
   the run's first log line.

## Boundaries

**This is not penny-pinching.** Use the expensive instance when the work needs
it. The rule is about knowing when it stops, not about how big it is.

**Teardown is not deletion of results.** Copy outputs, models, and logs to
durable storage first. Then remove the thing that bills.

## The test

At the end of the session, run the provider's list commands for every resource
type you touched. The output should show nothing you started still running,
or each survivor should be named in your report with its reason and its stop
command. For an unattended run, its first log line should name the billing
route, and that route should be the one the owner asked for.

## Where it comes from

Several projects that used cloud notebooks, model endpoints, and batch
clusters. Nearly every session ended with the owner asking to stop the space,
kill the domain, or turn everything down so it would not bill overnight. In a
separate set of incidents, background agent loops ran against a metered cloud
provider for days instead of the team plan, because a stray variable in the
environment won. See also
[Operable unattended loops](../principle-operable-unattended-loops/SKILL.md).
