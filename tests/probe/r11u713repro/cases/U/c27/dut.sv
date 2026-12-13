typedef logic [31:0] ele_t;
typedef ele_t [1:0] sh_t;
module top(input logic [63:0] r, output logic [63:0] o);
  logic [3:0] k;
  sh_t a [2], c [4];
  assign k = '0;
  assign a[0] = r;
  assign o = a[0];
endmodule
