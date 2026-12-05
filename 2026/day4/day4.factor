USING: kernel io math.combinatorics ranges sequences sequences.extras interpolate sequences.repeating ;
IN: day4

: repeated= ( short long -- ? )
[ length cycle ] [ nip sequence= ] 2bi ;

: min-repeat-length ( filled -- n )
 dup length [1..b] [ dupd head-slice swap repeated= ] with find nip ;

:: fill-in ( template args! -- str )
template [ dup CHAR: ? = [ drop args unclip swap args! ] when ] map ;

MEMO: min-length ( template -- n )
 dup [ CHAR: ? = ] count "roygbv" swap all-selections [ { "" } ] when-empty [ fill-in min-repeat-length ] with map-minimum ;

read-lines harvest [ min-length ] map-sum
"Part 1: ${}\n" interpolate
