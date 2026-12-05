def group($n):
    . as $str |
    [range(0; length; $n) | $str[. : . + $n] | (. + "?" * ($n - length)) / ""]
;

def fits($n; $str):
    $str | group($n) | transpose | all(unique | length == 1 or (length == 2 and index("?")))
;

def minLength:
    . as $str | first(range(1; length + 1) | select(fits(.; $str))) 
;

[inputs | select(length > 0)] | {
    "Part 1": map(minLength) | add, "Part 2": join("") | minLength 
} 
