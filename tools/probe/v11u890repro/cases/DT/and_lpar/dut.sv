module top(input a, output b);
  localparam L = 4;
  and #L g (b, a, a);
endmodule
