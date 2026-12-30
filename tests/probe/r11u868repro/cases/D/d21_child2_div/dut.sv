// § selLhsLitOpReducerEnc868
module c(output [7:0] y);
  assign y[1] = 6/2;
endmodule
module top(output [7:0] y1, y2);
  c u1(y1);
  c u2(y2);
endmodule
