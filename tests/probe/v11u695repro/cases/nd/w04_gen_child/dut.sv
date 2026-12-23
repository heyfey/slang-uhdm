package p;
  typedef logic [7:0] ele_t;
  typedef ele_t [1:0] sh_t;
endpackage
module leaf (input logic [15:0] r, output logic [15:0] o);
  p::sh_t v;
  assign v = r;
  assign o = v;
endmodule
module top (input logic [15:0] r, output logic [15:0] o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    leaf u (r, o[i]);
  end
endmodule
