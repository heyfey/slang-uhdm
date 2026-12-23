package p;
  localparam [19:0] U = 20'h0_8000;
endpackage
module m (input logic [19:0] a, output logic y);
  import p::*;
  assign y = a == U;
endmodule
module top (input logic [19:0] a, output logic y1, y2);
  m m1(.a(a), .y(y1));
  m m2(.a(a), .y(y2));
endmodule
