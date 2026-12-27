module top(input a, output reg o);
  wire global;
  assign global = a;
  always_comb o = global;
endmodule
