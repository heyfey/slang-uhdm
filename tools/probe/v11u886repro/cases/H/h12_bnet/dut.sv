module top(input a, input [15:0] v, output y);
  parameter A0 = 1'b1;
  localparam A1 = A0;
  localparam A2 = A1;
  localparam A3 = A2;
  localparam A4 = A3;
  localparam A5 = A4;
  localparam A6 = A5;
  localparam A7 = A6;
  localparam A8 = A7;
  localparam A9 = A8;
  localparam A10 = A9;
  localparam A11 = A10;
  localparam [3:0] P = A11;
  wire [P:0] w;
  assign y = w[0] & a;
endmodule
