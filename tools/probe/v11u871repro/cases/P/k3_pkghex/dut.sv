package q;
  parameter W = 8'h17;
endpackage
module top;
  parameter Z = 1;
  parameter F = Z ? q::W : 3;
endmodule
