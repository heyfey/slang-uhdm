// r11u550 E/e07: anonymous int enum member read into a 16-bit and a 64-bit target.
module top(output logic [15:0] o1, output logic [63:0] o2);
  enum {a=10, b} g;
  assign o1 = b;
  assign o2 = a;
endmodule
