#!/bin/bash -e

github_vars=$(compgen -e | grep -c '^GITHUB_' || true)
actions_vars=$(compgen -e | grep -c '^ACTIONS_' || true)
socket=no; runner_paths=no; null_stdin=no
[[ -e /var/run/docker.sock ]] && socket=yes
[[ -e /home/runner/work/_temp || -e /opt/hostedtoolcache ]] && runner_paths=yes
[[ /dev/stdin -ef /dev/null ]] && null_stdin=yes
uid=$(id -u)
caps=$(awk '$1 == "CapEff:" {print $2}' /proc/self/status)
echo "Container: GITHUB_=$github_vars ACTIONS_=$actions_vars docker.sock=$socket runner_paths=$runner_paths uid=$uid CapEff=$caps stdin_is_dev_null=$null_stdin"
[[ $github_vars == 0 && $actions_vars == 0 && $socket == no && $runner_paths == no && $uid != 0 && $caps =~ ^0+$ && $null_stdin == yes ]] || exit 1

EXIT_CODE=0
PROJECT_ROOT='../../tests/data/nested-create'

PYTHONIOENCODING=UTF-8 ${COV_CMD} ${BIN} -d test run -p ${PROJECT_ROOT}  >& /tmp/output || EXIT_CODE=$?

if [[ ${EXIT_CODE} -ne 0 ]] ; then
    echo '$ taskcat test -p ./tests/data/nested-create'
    cat /tmp/output
    echo "FAILED: expected exit code to be 0"
    exit 1
fi

rm -rf ${PROJECT_ROOT}/taskcat_outputs
