module top(input a, output b);
  time iv;
  buf #(iv, 2) g (b, a);
endmodule
