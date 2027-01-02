module top(input a, output b);
  real iv;
  buf #(iv, 2) g (b, a);
endmodule
