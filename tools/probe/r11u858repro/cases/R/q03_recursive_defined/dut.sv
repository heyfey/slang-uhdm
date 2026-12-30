module sub(input logic a, output logic b);
  top ut(a, b);
endmodule
module top(input logic a, input logic c, input logic [3:0] v, output logic b);
  sub s1(.a(a), .b(b));
endmodule
