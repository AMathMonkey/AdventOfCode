USING: kernel io math.combinatorics ranges sequences sequences.extras interpolate sequences.repeating combinators.short-circuit ;
IN: day4

: repeated= ( short long -- ? )
[ length cycle ] keep [ { [ nip CHAR: ? = ] [ = ] } 2|| ] 2all? ;

: fill-in ( args template -- str )
[ dup CHAR: ? = [ drop unclip ] when ] map nip ;

: min-length ( template -- n )
 dup length [1..b] [ 
    dupd head dup [ CHAR: ? = ] count
    [ 0 = ] [ drop 1 "X" ] [ "roygbv" ] 1if 
    swap rot roll '[ _ fill-in _ repeated= ] find-selection 
] with find nip ;

read-lines harvest [ [ min-length ] map-sum ] [ "" join drop "unimplemented" ] bi
"Part 1: ${}\nPart 2: ${}\n" interpolate
