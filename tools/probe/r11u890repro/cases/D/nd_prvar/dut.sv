module top(input a, output b);
  real rv;
  wire #(rv) w = a;
  assign b = w;
endmodule
