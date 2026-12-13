typedef logic [15:0] ele_t;
typedef ele_t [1:0] sh_t;
typedef ele_t [3:0] wd_t;
module top(input logic [63:0] r, output logic [63:0] o);
  wd_t w [2];
  sh_t a [2];
  sh_t b;
  assign w[0] = r;
  assign a[0] = r[31:0];
  assign b = a[0];
  assign o = {b, w[0][1:0]};
endmodule
