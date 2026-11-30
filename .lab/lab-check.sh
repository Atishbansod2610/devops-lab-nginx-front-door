#!/usr/bin/env bash
rc=0
code=$(grep -vE '^[[:space:]]*#' clippy.conf 2>/dev/null | sed 's/#.*//')
if grep -qE '^[[:space:]]*upstream[[:space:]]+clippy_app' <<< "$code"; then echo "- ✅ clippy.conf has the upstream block clippy_app (step 3)"
else echo "- ❌ clippy.conf needs an upstream block called clippy_app (step 3)"; rc=1; fi
if grep -qE 'proxy_pass[[:space:]]+http://clippy_app' <<< "$code"; then echo "- ✅ proxy_pass sends traffic to the upstream"
else echo "- ❌ proxy_pass must point at http://clippy_app (step 3)"; rc=1; fi
if grep -q 'proxy_set_header' <<< "$code"; then echo "- ✅ clippy.conf passes headers to the app (step 2)"
else echo "- ❌ clippy.conf needs the proxy_set_header lines (step 2)"; rc=1; fi
if grep -q 'return 301' <<< "$code"; then echo "- ✅ clippy.conf redirects www (step 4)"
else echo "- ❌ clippy.conf needs the www redirect with return 301 (step 4)"; rc=1; fi
exit $rc
