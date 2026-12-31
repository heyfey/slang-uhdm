package q;
  parameter W = 8;
endpackage
module top;
  parameter Z = 1;
  parameter W = 8;
  parameter F = Z ? W : 3;
endmodule
