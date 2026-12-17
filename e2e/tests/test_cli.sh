#!/bin/bash -e

# Exercise an EOF-reading child only with the expected isolated input.
[[ /dev/stdin -ef /dev/null ]] || exit 2
cat > /dev/null
echo "Read standard input through EOF; returning the intentional failure."
exit 1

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
