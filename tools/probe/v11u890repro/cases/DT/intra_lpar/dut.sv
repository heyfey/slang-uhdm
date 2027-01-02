module top(input a, output b);
  localparam L = 4;
  reg r;
  initial r = #L a;
endmodule
