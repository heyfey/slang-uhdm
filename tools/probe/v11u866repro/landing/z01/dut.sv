module top(input logic [3:0] a, output logic [3:0] y);
  parameter W = 4;
  localparam L = 2;
  ghost u(.a(a), .w(W), .l(L), .y(y));
endmodule
