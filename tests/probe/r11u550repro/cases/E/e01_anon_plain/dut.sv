// r11u550 E/e01: a cont_assign reads a member of an anonymous int enum.
module top(output logic [31:0] o1, output logic [31:0] o2);
  enum {a=10, b} g;
  assign o1 = b;
  assign o2 = a;
endmodule
