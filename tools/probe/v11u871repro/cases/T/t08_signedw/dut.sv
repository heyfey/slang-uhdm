module top;
  parameter Z = 1;
  parameter logic signed [39:0] X1 = 40'd3;
  parameter logic signed [3:0] X2 = 4'd3;
  parameter logic signed [31:0] X3 = 32'd3;
  parameter signed [7:0] X4 = 8'd3;
  parameter logic [39:0] X5 = 40'd3;
  parameter A1 = Z ? X1 : 7;
  parameter A2 = Z ? X2 : 7;
  parameter A3 = Z ? X3 : 7;
  parameter A4 = Z ? X4 : 7;
  parameter A5 = Z ? X5 : 7;
endmodule
