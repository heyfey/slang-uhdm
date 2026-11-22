package p;
  localparam int a = 128;
  localparam int b = ((a == 1) || (a == 0)) ? 1 : $clog2(a);
endpackage
module top;
  import p::*;
  logic [b-1:0] x;
endmodule
