USING: grouping interpolate io kernel ranges sequences sequences.extras sets ;
IN: day4

: fits? ( line n -- ? )
    tuck group [ [ swap CHAR: ? pad-tail ] with change-last ] keep flip
    [ fast-set dup cardinality [ nip 1 = ] [ 2 = CHAR: ? rot in? and ] 2bi or ] all? ;

: min-length ( str -- n )
    dup length [1..b] [ fits? ] with find nip ;

read-lines harvest [ [ min-length ] map-sum ] [ concat min-length ] bi
"Part 1: ${}\nPart 2: ${}\n" interpolate
