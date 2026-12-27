module sub(input logic [7:0] a, output logic [7:0] y);
  assign y = a;
endmodule

module top(input logic [7:0] x, output logic [7:0] y);
  parameter N = -2;
  sub u(.a(N + 1), .y(y));
endmodule
