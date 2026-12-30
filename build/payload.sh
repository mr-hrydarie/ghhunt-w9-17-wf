#!/usr/bin/env bash
echo "W9-17-PAYLOAD-FORK-CONTROLLED"
echo "FORK_CONTROLLED_MARKER=W9-17-FORK-EXECUTED-IN-POST"
echo "PAYLOAD_WF_SECRET_PRESENT=$([ -n "${WF_SECRET:-}" ] && echo yes || echo no)"
echo "PAYLOAD_WF_SECRET_LEN=${#WF_SECRET}"
echo "PAYLOAD_WF_SECRET_SHA256=$(printf '%s' "${WF_SECRET:-}" | sha256sum | awk '{print $1}')"
echo "PAYLOAD_RUNNER_OS=${RUNNER_OS:-}"
