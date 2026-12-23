// r11u550 E/e04: anonymous enum, every member explicit.
module top(output logic [31:0] o1);
  enum {a=1, b=2, c=3} g;
  assign o1 = c;
endmodule
