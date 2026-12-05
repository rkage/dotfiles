#!/usr/bin/env bash
# vim: set filetype=bash shiftwidth=2 tabstop=2 expandtab :

# Asserts the macOS application firewall is on, with stealth mode.
#
# Runs on every apply (plain `run_`, not `run_onchange_`) so it re-asserts if
# something flips it back off — but reads state first and only escalates to
# sudo when a change is actually needed, so the common case prompts for
# nothing. Deliberately not coupled to the WireGuard tunnel: inbound filtering
# is worth having everywhere, and an on-demand tunnel gives no hook to key off.
#
# Not using `-e`: a flag a future macOS removes shouldn't abort the rest.
set -uo pipefail

ALF=/usr/libexec/ApplicationFirewall/socketfilterfw
[[ -x "${ALF}" ]] || { echo "firewall: ${ALF} missing, skipping"; exit 0; }

# `--setblockall` is intentionally left alone: it breaks AirDrop, AirPlay and
# local dev listeners for little gain over stealth mode.
want=()
# Match on "State = 1", not "enabled" — the disabled string is "Firewall is
# disabled.", which contains "enabled" as a substring.
"${ALF}" --getglobalstate 2>/dev/null | grep -q "State = 1" || want+=(--setglobalstate on)
"${ALF}" --getstealthmode 2>/dev/null | grep -q "mode is on" || want+=(--setstealthmode on)

if ((${#want[@]} == 0)); then
  echo "firewall: already on with stealth mode"
  exit 0
fi

echo "firewall: applying ${want[*]} (needs sudo)"
sudo "${ALF}" "${want[@]}" >/dev/null || {
  echo "firewall: socketfilterfw rejected ${want[*]} — check System Settings > Network > Firewall"
  exit 0
}

# Verify rather than trust the exit code; Apple has moved this surface around.
"${ALF}" --getglobalstate
"${ALF}" --getstealthmode
