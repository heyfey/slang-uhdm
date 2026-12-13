typedef logic [31:0] ele_t;
typedef ele_t [1:0] sh_t;
module t1(input logic [63:0] r, output logic [63:0] o);
  sh_t a [2];
  assign a[0] = r;
  assign o = a[0];
endmodule
module t2(input logic [63:0] r, output logic [63:0] o);
  sh_t b;
  assign b = r;
  assign o = b;
endmodule
