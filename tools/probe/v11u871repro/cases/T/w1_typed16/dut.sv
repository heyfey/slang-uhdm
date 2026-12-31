module top;
  parameter Z = 1;
  parameter X = 8'hA7;
  parameter [15:0] B = Z ? X : 7;
endmodule
