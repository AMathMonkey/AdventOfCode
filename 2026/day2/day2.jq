# jq -Rnf day2.jq < input.txt
"roygbv" / "" as $order |
"rvbgyo" / "" as $sort_order |
def solve:
    reduce .[] as $c (0; . + 1 | until($order[. % ($order | length)] == $c; . + 1))
;
input | . / "" | { "Part 1": solve, "Part 2": (sort_by(. as $c | $sort_order | index($c)) | solve) }
