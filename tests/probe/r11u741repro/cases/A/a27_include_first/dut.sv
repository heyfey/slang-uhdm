class B #(parameter p = 1);
  bit [p-1:0] x;
endclass
`include "hdr.svh"
typedef B#(64) Y;
