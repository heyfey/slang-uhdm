package p;
  localparam int W = 2;
  typedef logic [7:0] ele_t;
  typedef ele_t [W-1:0] sh_t;
endpackage
module top (input logic [15:0] r, output logic [15:0] o);
  p::sh_t v;
  assign v = r;
  assign o = v;
endmodule
