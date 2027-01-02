module top(input a, output b);
  real rv;
  nmos #rv g (b, a, a);
endmodule
