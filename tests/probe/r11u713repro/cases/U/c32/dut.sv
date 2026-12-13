typedef logic [31:0] ele_t;
typedef ele_t [1:0] sh_t;
module sub(input logic [63:0] r, output logic [63:0] o);
  sh_t x;
  assign x = r;
  assign o = x;
endmodule
module top(input logic [63:0] r, output logic [63:0] o, p);
  sub u0(r, p);
  logic [63:0] a;
  assign a = r;
  assign o = a;
endmodule
