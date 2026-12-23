typedef logic [31:0] ele_t;
typedef ele_t [1:0] sh_t;
module sub(input logic [63:0] r, output logic [63:0] o);
  sh_t x;
  assign x = r;
  assign o = x;
endmodule
module top(input logic [63:0] r, output logic [63:0] o);
  sh_t a;
  sub u0(r, a);
  assign o = a;
endmodule
