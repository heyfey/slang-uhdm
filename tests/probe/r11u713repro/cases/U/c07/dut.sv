typedef logic [31:0] ele_t;
typedef ele_t [1:0] sh_t;
module zsub(input logic [63:0] r, output sh_t o);
  assign o = r;
endmodule
module top(input logic [63:0] r, output logic [63:0] o);
  sh_t a;
  zsub u0(r, a);
  assign o = a;
endmodule
