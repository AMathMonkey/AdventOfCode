USING: assocs circular formatting io kernel math math.parser prettyprint sequences ;

IN: day2

"roygbv" <circular>
0

readln

[ [ 1 + ] dip [ 2over swap nth = ] curry [ 1 + ] until ] each

"Part 1: %s\n" printf drop
