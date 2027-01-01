module top;
  sub #(.P(9_223_372_036_854_775_807)) u();
endmodule

module sub;
  parameter logic [71:0] P = 72'h0;
endmodule
