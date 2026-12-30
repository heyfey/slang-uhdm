// § selLhsLitOpReducerEnc868
module c #(parameter P = 6) (output [7:0] y);
  assign y[1] = P/2;
endmodule
module top(output [7:0] y1, y2);
  c #(.P(8)) u1(y1);
  c u2(y2);
endmodule
