typedef logic [31:0] ele_t;
typedef logic [63:0] sh_t;
module top(input logic [63:0] r, output logic [63:0] o);
  sh_t a [2];
  assign a[0] = r;
  assign a[1] = r;
  assign o = a[1];
endmodule
