module top(input a, output b);
  shortint iv;
  buf #(iv, 2) g (b, a);
endmodule
