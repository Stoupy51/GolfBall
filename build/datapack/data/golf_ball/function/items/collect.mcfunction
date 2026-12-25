
#> golf_ball:items/collect
#
# @executed	as the player & at current position
#
# @within	golf_ball:items/give_back with storage golf_ball:temp owner
#
# @args		UUID (unknown)
#

$data modify storage golf_ball:temp given append from storage golf_ball:main items_aside[{UUID:$(UUID)}]
$data remove storage golf_ball:main items_aside[{UUID:$(UUID)}]

