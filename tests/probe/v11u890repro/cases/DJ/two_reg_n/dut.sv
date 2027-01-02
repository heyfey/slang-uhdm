module top(input a, output b);
  reg iv;
  buf #(iv, 2) g (b, a);
endmodule
