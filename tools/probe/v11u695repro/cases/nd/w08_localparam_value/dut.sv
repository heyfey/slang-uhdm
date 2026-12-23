package p;
  typedef logic [7:0] ele_t;
  typedef ele_t [1:0] sh_t;
endpackage
module top (input logic [15:0] r, output logic [15:0] o);
  localparam p::sh_t C = 16'h00FF;
  p::sh_t v;
  assign v = r ^ C;
  assign o = v;
endmodule
