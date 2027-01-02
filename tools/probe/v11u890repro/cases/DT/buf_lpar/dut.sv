module top(input a, output b);
  localparam L = 4;
  buf #L g (b, a);
endmodule
