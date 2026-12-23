typedef logic [31:0] ele_t;
typedef ele_t [1:0] sh_t;
module top(input logic [63:0] r, output logic [63:0] o);
  sh_t a [2];
  sh_t b;
  assign a[0] = r;
  assign a[1] = r;
  assign b = a[1];
  assign o = b;
endmodule
