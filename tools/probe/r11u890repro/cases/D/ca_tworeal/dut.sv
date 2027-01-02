module top(input a, output b);
  real rv;
  assign #(rv,0) b = a;
endmodule
