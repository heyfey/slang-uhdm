module top(input a, output reg o);
  wire soft;
  assign soft = a;
  always_comb o = soft;
endmodule
