module top(input a, output b);
  real rv;
  assign #(rv) b = a;
endmodule
