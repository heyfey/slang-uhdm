package p;
  parameter N = 3;
  localparam [N-1:0] X = 'd5;
endpackage
module top(output [7:0] o);
  assign o = p::X;
endmodule
