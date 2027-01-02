module top(input a, output b);
  localparam L = 4;
  nmos #L g (b, a, a);
endmodule
