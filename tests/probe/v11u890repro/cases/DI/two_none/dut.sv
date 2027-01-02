module top(input a, output b);
  integer iv;
  buf #(iv, 2) g (b, a);
endmodule
