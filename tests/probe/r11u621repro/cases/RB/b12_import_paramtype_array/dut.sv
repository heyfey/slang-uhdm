package p;
  parameter int unsigned W = 33;
endpackage
module top import p::*; #(parameter logic [W:0] P [2] = '{5, 6}) (input logic [1:0] x);
endmodule
