module top(input logic a, b);
  always_comb assert (a <-> b);
endmodule
