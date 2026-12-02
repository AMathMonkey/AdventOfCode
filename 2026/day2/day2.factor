USING: circular interpolate io kernel math math.statistics sequences sequences.extras sorting ;
IN: day2

: solve ( str -- n )
    "roygbv" <circular> 0 rot
    [ [ 1 + ] dip [ 2over nth-of = ] curry [ 1 + ] until ] each nip ;

readln dup [ "rvbgyo" index ] sort-by [ solve ] bi@
"Part 1: ${}\nPart 2: ${}\n" interpolate
