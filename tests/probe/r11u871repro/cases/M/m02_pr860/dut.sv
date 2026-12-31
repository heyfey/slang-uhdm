// pr860: an untyped parameter that is a bare read of a folded ternary.
module top;
  parameter W = 8;
  parameter A = 0;
  parameter M = (!A) ? 7 : W;
  parameter B = M;
endmodule
