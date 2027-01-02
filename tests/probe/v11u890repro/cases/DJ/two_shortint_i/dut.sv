module top(input a, output b);
  shortint iv = 1;
  buf #(iv, 2) g (b, a);
endmodule
