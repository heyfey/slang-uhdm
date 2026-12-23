// r11u550 E/e05: anonymous enum with a logic [3:0] base.
module top(output logic [3:0] o1, output logic [3:0] o2);
  enum logic [3:0] {a=4'd1, b} g;
  assign o1 = b;
  assign o2 = a;
endmodule
