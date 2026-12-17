#!/bin/sh
if [ "${1-} ${2-}" != "profile list" ]; then
    echo "Unexpected minikube command: $*" >&2
    exit 1
fi
printf '{"valid":[],"invalid":[]}\n'
