USING: assocs io kernel math math.parser math.statistics prettyprint sequences sorting formatting ;

IN: day1

read-lines [ string>number ] map sift histogram inv-sort-values keys 
[ 3 head-slice 1 [ * ] reduce "Part 1: %s\n" printf ]
[ 3 tail-slice* 1 [ * ] reduce "Part 2: %s\n" printf ] bi
