module top(input a, output b);
  localparam L = 4;
  assign #L b = a;
endmodule
