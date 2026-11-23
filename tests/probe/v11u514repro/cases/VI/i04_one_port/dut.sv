module sink(input i);
endmodule
module top;
  logic a, b, c;
  sink s0 (a), s1 (b), s2 (c);
endmodule
