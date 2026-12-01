# jq -Rf day1.jq < input.txt
def prod: reduce .[] as $n (1; . * $n);
[inputs] | reduce .[] as $n ({}; .[$n] += 1) | to_entries | sort_by(.value) | map(.key | tonumber) |
{ "Part 1": (.[-3:] | prod), "Part 2": (.[:3] | prod) }
