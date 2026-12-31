module top;
  parameter int W = 8;
  parameter X = 8'h17;
  parameter Z = 1;
  parameter A1 = Z ? W : 7;
  parameter int A2 = Z ? W : 7;
  parameter [7:0] A3 = Z ? X : 7;
  parameter A4 = Z ? X : 7;
  parameter A5 = Z ? (W + 1) : 7;
endmodule
