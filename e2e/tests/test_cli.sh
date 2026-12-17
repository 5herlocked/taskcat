#!/bin/bash -e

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

# Report only counts and presence, never environment values.
github_count=$(compgen -e | grep -c '^GITHUB_' || true)
actions_count=$(compgen -e | grep -c '^ACTIONS_' || true)
socket=no
runner_files=no
if [[ -e /var/run/docker.sock ]]; then socket=yes; fi
if [[ -e /home/runner/work/_temp || -e /opt/hostedtoolcache ]]; then runner_files=yes; fi
echo "Container: GITHUB_=${github_count} ACTIONS_=${actions_count} docker.sock=${socket} runner_paths=${runner_files}"
[[ ${github_count} == 0 && ${actions_count} == 0 && ${socket} == no && ${runner_files} == no ]]
