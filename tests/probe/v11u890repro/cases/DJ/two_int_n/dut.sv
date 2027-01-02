module top(input a, output b);
  int iv;
  buf #(iv, 2) g (b, a);
endmodule
