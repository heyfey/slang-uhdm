module sub(input logic [7:0] a, output logic [7:0] y);
  assign y = a;
endmodule

module top(input logic [7:0] x, output logic [7:0] y);
  parameter int unsigned U = 3;
  sub u(.a(U + 1), .y(y));
endmodule
