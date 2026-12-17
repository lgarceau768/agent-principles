---
name: principle-verify-from-a-clean-room
description: "Apply when you write or change an install path, setup guide, onboarding script, release artifact or any instruction a stranger will follow. Run it as that stranger would, on a machine or profile with none of your credentials, caches, tools or network access, and treat every step you had to improvise as a bug in the instructions."
license: MIT
metadata:
  category: verification
  summary: "Test setup instructions on a machine that has none of your state."
  when: "You wrote install or setup steps and have only run them where you already work."
---

# Verify From a Clean Room

Your machine is the worst place to test your own setup instructions. It has the
tool you installed last year, the credential in your keychain, the cache that
makes the download fast and the config you forgot you wrote. The instructions
pass there for reasons that will not be true for the next person.

**Why:** The failures are all of one kind: the step worked because of something
the instructions never mention. A command-line tool is "not recognized" on a
fresh machine. A private repo cannot be fetched without a login the guide never
asks for. An offline install quietly reaches for the network. A path assumes
the shell you use. Each costs the reader an hour, and each is invisible to the
author.

## The pattern

1. **Pick the cleanest stand-in you have.** A new user account, a container, a
   fresh VM, a scratch `HOME`. The more it differs from your machine, the more
   it proves.
2. **Follow the written steps only.** Open the document, and do what it says
   and nothing else. The moment you reach for something it does not say,
   that is a defect: write the step into the document, then rerun from the top.
3. **Take things away on purpose.** Run once with the network off if the guide
   claims it works offline. Run once without your credentials if it claims it
   is public. Run once with an older runtime than yours.
4. **Make the failure messages part of the guide.** Where a step is likely to
   fail (wrong runtime, missing permission, port in use), the guide names the
   symptom and the fix. Verify by causing the failure.
5. **End with an observable success.** The last step is a command whose output
   proves it worked ("list the skills; you should see 56"), not "you should be
   good to go".
6. **Hand it to one real person when it matters.** A stranger's first run finds
   what your simulation missed. Ask them to paste the output rather than say
   "it worked".

## The test

You can say which stand-in you used, what it lacked that your machine has, and
which steps you added to the guide because of it. "Works on my machine" is the
starting claim, not the finding.

Related: [Rehearse the Live Run](../principle-rehearse-the-live-run/SKILL.md),
[Prove It Works](../principle-prove-it-works/SKILL.md),
[Verify the Verifier](../principle-verify-the-verifier/SKILL.md).

## Where it comes from

Handing a tool to testers on machines that were not the author's, the first
runs failed on things the author's machine hid: a missing command-line tool, a
login the guide never mentioned, an install that was meant to work from an
offline archive and reached for the network. Each fix went into the guide, and
the next clean machine passed.
