// r11u550 E/e06: anonymous enum member read in an always_comb and a cont_assign.
module top(output logic [31:0] o1, output logic [31:0] o2);
  enum {a, b, c} g;
  assign o1 = c;
  always_comb o2 = b;
endmodule
