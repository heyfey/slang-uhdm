typedef logic [31:0] ele_t;
typedef ele_t [1:0] sh_t;
module top(input logic [63:0] r, output logic [63:0] o);
  sh_t a [2], c [3];
  assign a[0] = r;
  assign c[0] = r;
  assign o = a[0] ^ c[0];
endmodule
