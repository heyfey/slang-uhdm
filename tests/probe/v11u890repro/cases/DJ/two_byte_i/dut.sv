module top(input a, output b);
  byte iv = 1;
  buf #(iv, 2) g (b, a);
endmodule
