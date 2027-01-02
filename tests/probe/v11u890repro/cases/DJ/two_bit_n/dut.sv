module top(input a, output b);
  bit iv;
  buf #(iv, 2) g (b, a);
endmodule
