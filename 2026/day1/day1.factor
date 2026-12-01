USING: assocs io kernel math math.parser math.statistics prettyprint sequences sorting formatting ;

IN: day1

read-lines [ string>number ] map sift histogram inv-sort-values keys
3 [ head-slice ] [ tail-slice* ] 2bi [ 1 [ * ] reduce ] bi@ "Part 1: %s\nPart 2: %s\n" printf
