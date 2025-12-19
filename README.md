# Frequency_divider_by_n

Designed a parameterized frequency divider with can divide the input clock up to f/30. 

used posedge to toggle the clock for even values of n.

used the negedge to toggle the clock for odd values of n to get that extra 0.5 cycle.

every time a count reaches value n it resets that is also a toggle. 
