typedef logic [31:0] ele_t;
typedef ele_t [1:0] sh_t;
module top(input logic [63:0] r, output logic [63:0] o);
  sh_t b;
  sh_t a [2];
  assign a[0] = r;
  assign b = r;
  assign o = a[0] ^ b;
endmodule
