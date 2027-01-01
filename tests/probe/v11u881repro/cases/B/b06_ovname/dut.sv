module top;
  localparam N = 9_223_372_036_854_775_807;
  sub #(.P(N)) u();
endmodule

module sub;
  parameter logic [71:0] P = 72'h0;
endmodule
