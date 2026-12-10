package p;
  localparam [19:0] U = 20'h0_8000;
endpackage
module top (input logic [19:0] a, input logic s, output logic [19:0] y);
  import p::*;
  assign y = s ? U : a;
endmodule
