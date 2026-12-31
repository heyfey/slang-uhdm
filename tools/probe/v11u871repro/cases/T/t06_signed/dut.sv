module top;
  parameter Z = 1;
  parameter logic signed [7:0] X1 = 8'd3;
  parameter logic [7:0] X2 = 8'd3;
  parameter logic signed [7:0] X3 = -8'sd3;
  parameter logic [7:0] X4 = -8'sd3;
  parameter logic signed [7:0] X5 = 8'sd3;
  parameter A1 = Z ? X1 : 7;
  parameter A2 = Z ? X2 : 7;
  parameter A3 = Z ? X3 : 7;
  parameter A4 = Z ? X4 : 7;
  parameter A5 = Z ? X5 : 7;
  parameter B1 = X1;
  parameter B2 = X2;
  parameter B3 = X3;
  parameter B4 = X4;
  parameter B5 = X5;
endmodule
