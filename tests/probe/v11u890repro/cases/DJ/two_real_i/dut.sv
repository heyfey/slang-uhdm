module top(input a, output b);
  real iv = 1.0;
  buf #(iv, 2) g (b, a);
endmodule
