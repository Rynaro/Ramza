#!/usr/bin/env bats
# The installed receiver is a prompt. Exercise its shipped constraints and templates.

setup() {
  cd "$BATS_TEST_DIRNAME/.."
}

@test "The same scout receives the request and returns the result" {
  jq -e '.steps[0].to.eidolon == "locke" and .steps[1].from.eidolon == "locke" and
    .steps[0].performative == "REQUEST" and .steps[1].performative == "INFORM"' templates/plan.junction.json
  grep -F '| `locke` | PROPOSE, INFORM, REFUSE | `scout-report` |' skills/verify-incoming/SKILL.md
}
