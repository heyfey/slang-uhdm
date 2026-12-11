package p;
  localparam int W = 2;
  typedef logic [W-1:0] t;
endpackage
module top(output logic o);
  p::t [1:0][3:0] x;
  always_comb x = '0;
  assign o = ^x;
endmodule
