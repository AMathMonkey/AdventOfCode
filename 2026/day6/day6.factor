USING: accessors arrays assocs combinators.extras continuations
grouping interpolate io kernel math math.combinatorics
math.parser ranges sequences sequences.extras sets splitting ;
IN: day6

:: distances-from ( grid id -- distances )
    H{ } clone :> distances
    HS{ } clone :> visited
    0 id distances set-at
    [
        grid assoc-size [
            1/0. :> min-distance!
            f :> u!
            grid keys [| id |
                id visited in? not id distances at 1/0. or min-distance < and [
                    id distances at min-distance!
                    id u!
                ] when
            ] each
            u [ return ] unless
            u visited adjoin
            grid keys [| v |
                v u grid at in? v visited in? not and [
                    u distances at 1 + :> alt
                    alt v distances at 1/0. or < [
                        alt v distances set-at
                    ] when
                ] when
            ] each
        ] times
    ] with-return distances ;

H{ } clone read-lines harvest [
    "-" split1 "," split [ dec> ] [ nip call 1array ] [ map nip ] 3bi 
    pick [ 3dup swapd [ push-at ] 3bi@ ] curry cartesian-each
] each
dup [ length 2 = ] filter-values keys [ distances-from ] with map 
unclip [ [ [ of ] dip = ] 2curry all? ] withd assoc-find 2drop "unimplemented"
"Part 1: ${}\nPart 2: ${}\n" interpolate