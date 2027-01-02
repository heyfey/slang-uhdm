module top(input a, output b);
  real iv = 0.5;
  buf #(iv) g (b, a);
endmodule
