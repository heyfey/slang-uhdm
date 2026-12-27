module top(input a, output reg o);
  wire bit;
  assign bit = a;
  always_comb o = bit;
endmodule
