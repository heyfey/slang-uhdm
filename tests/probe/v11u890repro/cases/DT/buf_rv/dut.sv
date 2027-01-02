module top(input a, output b);
  real rv;
  buf #rv g (b, a);
endmodule
