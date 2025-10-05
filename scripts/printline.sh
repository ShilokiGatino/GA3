 #!/bin/bash
set -euo pipefail

file="/fs/ess/PAS2880/users/bateman139/garrigos-data/meta/metadata.tsv"
line_numb="3"


cat $file | head -n $line_numb | tail -n 1

## Part D: Containers
