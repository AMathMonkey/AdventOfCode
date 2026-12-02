USING: assocs io kernel math math.parser math.statistics sequences sequences.extras sorting formatting ;
IN: day1

read-lines [ dec> ] map-sift sorted-histogram keys
3 [ tail-slice* ] [ head-slice ] 2bi [ product ] bi@ 
"Part 1: %s\nPart 2: %s\n" printf
