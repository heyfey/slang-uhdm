module top(input a, output b);
  int unsigned iv = 1;
  buf #(iv, 2) g (b, a);
endmodule
