module top(input a, output b);
  real iv = 0.5;
  buf #(iv, 2) g (b, a);
endmodule
