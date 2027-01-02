module top(input a, output b);
  localparam L = 4;
  wire #L w = a;
  assign b = w;
endmodule
