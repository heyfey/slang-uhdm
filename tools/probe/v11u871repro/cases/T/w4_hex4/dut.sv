module top;
  parameter Z = 1;
  parameter X = 4'hA;
  parameter [7:0] B = Z ? X : 7;
endmodule
