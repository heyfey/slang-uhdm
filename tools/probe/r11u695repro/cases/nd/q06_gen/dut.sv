package p;
  typedef logic [31:0] ele_t;
  typedef ele_t [1:0] sh_t;
endpackage
module top(input logic [63:0] r, output logic [191:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    p::sh_t src;
    assign src = r;
    assign o[i*64 +: 64] = src;
  end
endmodule
