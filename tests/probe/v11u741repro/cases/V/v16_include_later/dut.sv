class B #(parameter p = 1);
  bit [p-1:0] x;
endclass
typedef B#(4) X;
`include "hdr.svh"
module top;
  Y u;
  X v;
endmodule
