typedef logic [31:0] ele_t;
typedef ele_t [1:0] sh_t;
module zsub(input logic [63:0] r, output logic [63:0] o [2]);
  sh_t x [2];
  assign x[0] = r;
  assign x[1] = r;
  assign o[0] = x[0];
  assign o[1] = x[1];
endmodule
module top(input logic [63:0] r, output logic [63:0] o);
  sh_t a;
  logic [63:0] b [2];
  zsub u0(r, b);
  assign a = b[0];
  assign o = a;
endmodule
