module top(input a, output b);
  time iv = 1;
  buf #(iv, 2) g (b, a);
endmodule
