USING: grouping interpolate io kernel ranges sequences sequences.extras sequences.repeating sets ;
IN: day4

: fits? ( short long -- ? )
    [ length cycle ] 2keep swap [ length [ group ] curry bi@ ] keep
    length [ [ [ CHAR: ? pad-tail ] curry change-last ] keepd flip ] curry bi@ 
    [ append fast-set [ cardinality 1 = ] [ cardinality 2 = ] [ CHAR: ? swap in? ] tri and or ] 2all? ;

: min-length ( str -- n )
    dup length [1..b] [ [ head-slice ] keepd fits? ] with find nip ;

read-lines harvest [ [ min-length ] map-sum ] [ "" join min-length ] bi
"Part 1: ${}\nPart 2: ${}\n" interpolate
