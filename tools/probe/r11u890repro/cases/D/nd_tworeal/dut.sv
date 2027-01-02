module top(input a, output b);
  real rv;
  wire #(rv,0) w = a;
  assign b = w;
endmodule
