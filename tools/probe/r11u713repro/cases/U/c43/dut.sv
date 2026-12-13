typedef logic [31:0] ele_t;
typedef ele_t [1:0] sh_t;
module zsub(input logic [63:0] r, output sh_t o [2]);
  assign o[0] = r;
  assign o[1] = r;
endmodule
module top(input logic [63:0] r, output logic [63:0] o);
  sh_t a;
  logic [63:0] b [2];
  zsub u0(r, b);
  assign a = b[0];
  assign o = a;
endmodule
