module top;
  parameter Z = 1;
  parameter X = 8'hA7;
  parameter [7:0] B = Z ? X : 7;
endmodule
