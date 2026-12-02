```zsh
% cat input.txt | tr roygbv 012345 | fold -w 1            | awk 'BEGIN {p=0; a=0;} {a+=($1>p)?($1-p):(6-(p-$1)); p=$1;} END {print a}'
% cat input.txt | tr roygbv 612345 | fold -w 1 | sort -nr | awk 'BEGIN {p=0; a=0;} {a+=($1>p)?($1-p):(6-(p-$1)); p=$1;} END {print a}' 
```
