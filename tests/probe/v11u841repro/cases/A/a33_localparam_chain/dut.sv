module sub(input logic [7:0] a, output logic [7:0] y);
  assign y = a;
endmodule

module top(input logic [7:0] x, output logic [7:0] y);
  parameter W = 3;
  localparam L = W + 1;
  sub u(.a(L * 2), .y(y));
endmodule
