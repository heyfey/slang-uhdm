typedef logic [31:0] ele_t;
typedef ele_t [1:0] sh_t;
module sub #(parameter int N = 2) (input logic [63:0] r, output logic [63:0] o);
  sh_t x [N];
  assign x[0] = r;
  assign o = x[0];
endmodule
module top(input logic [63:0] r, output logic [63:0] o, p);
  sub #(.N(3)) u0(r, o);
  sub #(.N(4)) u1(r, p);
endmodule
