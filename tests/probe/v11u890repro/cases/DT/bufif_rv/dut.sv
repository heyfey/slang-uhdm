module top(input a, output b);
  real rv;
  bufif1 #rv g (b, a, a);
endmodule
