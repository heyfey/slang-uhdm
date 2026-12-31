module top;
  parameter Z = 1;
  parameter X = 4'b1010;
  parameter [7:0] B = Z ? X : 7;
endmodule
