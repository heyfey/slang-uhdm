module top(input a, output b);
  real rv;
  not #(rv,0) g (b, a);
endmodule
