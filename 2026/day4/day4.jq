def group($n):
    . as $str |
    [range(0; length; $n) | $str[. : . + $n] | (. + "?" * ($n - length)) / ""] | transpose
;

def fits($long):
    length as $length |
    [($long | group($length)), (. / "" | map([.]))] |
    transpose | all(add | unique | length == 1 or (length == 2 and index("?")))
;

def minLength:
    . as $str | first(range(1; length + 1) | select($str[:.] | fits($str))) 
;

[inputs | select(length > 0)] | {
    "Part 1": map(minLength) | add, "Part 2": join("") | minLength 
} 
