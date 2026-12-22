// verifier 789 grid A (range query naming a dimension): an int variable initializer
module m(input logic [9:0] d [5], output int o);
  int n = $high(d, 2);
  assign o = n;
endmodule
