module sub;
  parameter integer P = 007;
endmodule
module top;
  sub s();
  sub #(.P(009)) o();
endmodule
