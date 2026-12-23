typedef logic [31:0] ele_t;
typedef ele_t [1:0] sh_t;
module top(input logic [63:0] r, output logic [63:0] o);
  sh_t a;
  sh_t b;
  assign a = r;
  assign b = a;
  assign o = b;
endmodule
