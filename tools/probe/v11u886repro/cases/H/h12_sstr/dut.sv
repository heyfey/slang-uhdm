module top(input a, input [15:0] v, output y);
  parameter A0 = "AB";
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
  localparam [40:1] P = A11;
  foo u1(.x(P), .y(y), .a(a));
endmodule
