typedef logic [31:0] ele_t;
typedef ele_t [1:0] sh_t;
module sub(input logic [63:0] r, output sh_t o);
  assign o = r;
endmodule
module top(input logic [63:0] r, output logic [63:0] o);
  sh_t a [2];
  sub u0(r, a[0]);
  sub u1(r, a[1]);
  assign o = a[1];
endmodule
