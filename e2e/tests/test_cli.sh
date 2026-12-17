#!/bin/bash -e

EXIT_CODE=0
PROJECT_ROOT='../../tests/data/nested-create'

PYTHONIOENCODING=UTF-8 ${COV_CMD} ${BIN} -d test run -p ${PROJECT_ROOT}  > >(tee /tmp/output | grep --line-buffered -Eo '(tCaT|tcat)-(nested-create|badtemplateurl|retain-resources)-[a-zA-Z0-9-]+' | uniq) 2>&1 || EXIT_CODE=$?

if [[ ${EXIT_CODE} -ne 0 ]] ; then
    echo '$ taskcat test -p ./tests/data/nested-create'
    cat /tmp/output
    echo "FAILED: expected exit code to be 0"
    exit 1
fi

rm -rf ${PROJECT_ROOT}/taskcat_outputs
