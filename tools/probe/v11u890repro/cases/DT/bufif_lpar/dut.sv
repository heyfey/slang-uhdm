module top(input a, output b);
  localparam L = 4;
  bufif1 #L g (b, a, a);
endmodule
