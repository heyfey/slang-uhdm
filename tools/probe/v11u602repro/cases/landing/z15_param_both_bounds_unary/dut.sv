module top(input logic [7:0] a, output logic [7:0] y);
  parameter N = 2;
  localparam logic [-1:-N-2] P = '1;
  localparam bit [+3:-0] Q = 4'h5;
  assign y = a + P + Q;
endmodule
