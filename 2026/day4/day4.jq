def group($n):
    . as $str |
    [range(0; length; $n) | $str[. : . + $n] | (. + "?" * ($n - length)) / ""] | transpose
;

def fits($long; $short): [
        $long, ($short | until(length >= ($long | length); . + .)[:$long | length])
        | group($short | length)
    ] | transpose | all(add | unique | length == 1 or (length == 2 and index("?")))
;

def minLength:
    . as $str |
    first(range(1; length + 1) | select(fits($str; $str[:.]))) 
;

[inputs | select(length > 0)] | {
    "Part 1": map(minLength) | add, "Part 2": join("") | minLength 
} 
