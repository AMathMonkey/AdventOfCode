USING: arrays interpolate io kernel math prettyprint sequences sets math.matrices ;
IN: day3

:: get-tree-coords ( rows -- set )
    HS{ } clone :> tree-coords
    rows [| row i | 
        row [| ch j |
            ch CHAR: # = [ i j 2array tree-coords adjoin ] when 
        ] each-index
    ] each-index
    tree-coords ;

:: p1-square? ( i1 j1 i2 j2 tree-coords -- ? )
    i1 j2
    i2 j2
    i2 j1
    [ 2array tree-coords in? ] 2tri@ and and ;

:: rotate ( top-left top-right bottom-right bottom-left -- top-left top-right' bottom-right' bottom-left' )
    top-left 
    top-right first2 [ 1 + ] [ 1 - ] bi* 2array
    bottom-right first2 2 - 2array
    bottom-left first2 [ 1 - ] bi@ 2array ;

[let 
    read-lines harvest dup get-tree-coords :> tree-coords
    dimension first2 :> ( rows cols )
    0 :> part1!
    HS{ } clone :> part2
    tree-coords members [ first2 :> ( i1 j1 )
        i1 j1 [ 1 + ] bi@ :> ( i2! j2! )
        [ i2 rows 2 * < j2 cols 2 * < and ] [
            i1 j1 i2 j2 tree-coords p1-square?
            [ part1 1 + part1! ] when

            i1 j1 2array
            i1 j2 2array
            i2 j2 2array
            i2 j1 2array
            i2 i1 - 1 + [
                4dup 4array [ [ tree-coords in? ] all? ] [ fast-set part2 adjoin ] [ drop ] 1if
                rotate
            ] times 4drop
            i2 j2 [ 1 + ] bi@ j2! i2!
        ] while
    ] each
    part1 part2 cardinality "Part 1: ${}\nPart 2: ${}\n" interpolate
]
