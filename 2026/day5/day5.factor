USING: accessors combinators.extras grouping interpolate io
kernel math math.combinatorics math.parser pair-rocket ranges
sequences sequences.extras sets splitting ;
IN: day5

TUPLE: f-convert-to-oct ;
TUPLE: f-backspace ;
TUPLE: f-append a ;
TUPLE: f-multiply a ;
TUPLE: f-divide a ;
TUPLE: f-substitute a b ;

GENERIC: run-func ( n func -- n' )
M: f-convert-to-oct run-func
    drop >oct dec> ;
M: f-backspace run-func
    drop >dec but-last [ "0" ] when-empty dec> ;
M: f-append run-func
    a>> [ >dec ] dip append dec> ;
M: f-multiply run-func
    a>> * ;
M: f-divide run-func
    a>> /i ;
M: f-substitute run-func
    [ >dec ] dip [ a>> ] [ b>> ] bi replace dec> ;

: parse-func ( str -- tup )
    rest but-last
    {
        [ dup "oct" sequence= ] => [ 2drop f-convert-to-oct boa ]
        [ dup "bksp" sequence= ] => [ 2drop f-backspace boa ]
        [ dup dec> ] => [ drop f-append boa ]
        [ dup CHAR: * swap remove dec> ] => [ nip f-multiply boa ]
        [ dup CHAR: / swap remove dec> ] => [ nip f-divide boa ]
        [ "->" split1 f-substitute boa ]
    } cond* ;

[let
    readln split-words [ parse-func ] map
    [
        3 [0..b] [ all-selections ] with map-concat
        [ 0 [ run-func ] reduce ] map members sum
    ] [| operations |
        HS{ } clone :> visited
        HS{ 0 } clone :> result
        [ visited result [ cardinality ] bi@ = ] 
        [ result members [ [ operations [ dupd run-func [ nip 9999 > ] most result adjoin ] with each ] [ visited adjoin ] bi ] each ] 
        until 
        result members sum
    ] bi
    "Part 1: ${}\nPart 2: ${}\n" interpolate
]
