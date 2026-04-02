#!/bin/bash
#!/bin/bash

# check input
if [ $# -eq 0 ]; then
    echo "Usage: $0 <directory>"
    exit 1
fi

dir="$1"

# check if directory exists
if [ ! -d "$dir" ]; then
    echo "Error: Directory not found!"
    exit 1
fi

find "$dir" -type f -printf "%s\t%p\n" | sort -n | awk '{
    size = $1
    if (size < 1024) unit = size " B"
    else if (size < 1048576) unit = int(size/1024) " KB"
    else unit = int(size/1048576) " MB"
    $1 = ""
    printf "%-10s %s\n", unit, substr($0,2)
}'


