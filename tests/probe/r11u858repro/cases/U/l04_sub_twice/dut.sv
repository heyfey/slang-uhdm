module sub(input logic a, output logic b);
  foo u1(.x(a), .y(b));
endmodule
module top(input logic a, input logic c, input logic [3:0] v, output logic b);
  sub s1(.a(a), .b(b));
  sub s2(.a(c), .b());
endmodule
