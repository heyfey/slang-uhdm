module top;
  parameter Z = 1;
  parameter A = 8'h17;
  parameter B = Z ? A : 3;
endmodule
