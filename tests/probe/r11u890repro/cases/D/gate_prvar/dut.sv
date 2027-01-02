module top(input a, output b);
  real rv;
  not #(rv) g (b, a);
endmodule
