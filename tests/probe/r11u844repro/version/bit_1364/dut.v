module top(input a, output reg o);
  wire bit;
  assign bit = a;
  always @* o = bit;
endmodule
