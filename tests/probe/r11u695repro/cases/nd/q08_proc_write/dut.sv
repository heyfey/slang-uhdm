package p;
  typedef logic [31:0] ele_t;
  typedef ele_t [1:0] sh_t;
endpackage
module top(input logic [63:0] r, output logic [63:0] o);
  p::sh_t src;
  always_comb begin
    src = r;
    src[1] = r[31:0];
  end
  assign o = src;
endmodule
