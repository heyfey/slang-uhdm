typedef logic [31:0] ele_t;
typedef ele_t [1:0] sh_t;
module top(input logic [63:0] r, output logic [63:0] o);
  sh_t b [2];
  sh_t a [3];
  assign a[0] = r;
  assign b[1] = a[0];
  assign o = b[1];
endmodule
