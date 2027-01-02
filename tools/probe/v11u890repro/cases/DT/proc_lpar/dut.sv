module top(input a, output b);
  localparam L = 4;
  reg r;
  initial begin #L r = a; end
endmodule
