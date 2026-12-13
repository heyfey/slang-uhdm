typedef logic [31:0] ele_t;
typedef ele_t [1:0] sh_t;
module top(input logic [63:0] r, output logic [63:0] o);
  sh_t a;
  sub u0(r, o);
  assign a = r;
endmodule
module sub(input logic [63:0] r, output logic [63:0] o);
  sh_t x [3];
  assign x[0] = r;
  assign o = x[0];
endmodule
