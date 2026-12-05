USING: grouping interpolate io kernel ranges sequences sequences.extras sequences.repeating sets ;
IN: day4

: fits? ( short long -- ? )
    over length [ tuck group [ [ swap CHAR: ? pad-tail ] with change-last ] keep flip ] curry bi@
    [ append fast-set dup cardinality [ nip 1 = ] [ 2 = CHAR: ? rot in? and ] 2bi or ] 2all? ;

: min-length ( str -- n )
    dup length [1..b] [ [ head-slice ] keepd fits? ] with find nip ;

read-lines harvest [ [ min-length ] map-sum ] [ concat min-length ] bi
"Part 1: ${}\nPart 2: ${}\n" interpolate
