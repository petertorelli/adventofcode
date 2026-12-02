```zsh
% sort input.txt | uniq -c | sort -n | tail -3 | awk 'BEGIN {a=1} {a *= $2;} END {print a}'
% sort input.txt | uniq -c | sort -n | head -3 | awk 'BEGIN {a=1} {a *= $2;} END {print a}'
```
