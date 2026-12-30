module top(input logic a, input logic c, input logic [3:0] v, output logic b);
  reg [2:0] d = 0;
  foo u1(.x(d[0]), .y(b));
endmodule
