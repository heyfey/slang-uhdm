module top;
  parameter Z = 1;
  parameter A = 'h17;
  parameter B = Z ? A : 3;
endmodule
