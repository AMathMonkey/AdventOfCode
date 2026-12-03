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

:: square? ( i1 j1 i2 j2 tree-coords -- ? )
    i1 j2
    i2 j2
    i2 j1
    [ 2array tree-coords in? ] 2tri@ and and ;

[let 
    read-lines harvest dup get-tree-coords :> tree-coords
    dimension first2 :> ( rows cols )
    0 :> part1!
    tree-coords members [ first2 :> ( i1 j1 )
        i1 j1 [ 1 + ] bi@ :> ( i2! j2! )
        [ i2 rows < j2 cols < and ] [
            i1 j1 i2 j2 tree-coords square?
            [ part1 1 + part1! ] when
            i2 j2 [ 1 + ] bi@ j2! i2!
        ] while
    ] each
    part1 "Part 1: ${}\n" interpolate
]
