module top(input a, output b);
  byte iv;
  buf #(iv, 2) g (b, a);
endmodule
