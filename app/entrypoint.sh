#!/bin/bash

# env defaults
    export API_ID=${API_ID:-api_id_here};
    export API_HASH=${API_HASH:-api_hash_here};
    export PHONE_NUMBER=${PHONE_NUMBER:-phone_number_here};

    export TMPDIR=${TMPDIR:-/run/tmp};

# tmp dir
    mkdir -p "$TMPDIR";

# cmd
    EXEC_CMD=${@:-sleep 7666555444};
    FULL_CMD="exec $EXEC_CMD";
    echo "Start CMD: [$EXEC_CMD] [$FULL_CMD]";
    eval $FULL_CMD;

