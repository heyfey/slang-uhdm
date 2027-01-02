module top(input a, output b);
  int unsigned iv;
  buf #(iv, 2) g (b, a);
endmodule
