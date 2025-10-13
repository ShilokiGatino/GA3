 #!/bin/bash
set -euo pipefail

file="$1"
line_numb="$2"

cat $file | head -n $line_numb | tail -n 1

## Part D: Containers
