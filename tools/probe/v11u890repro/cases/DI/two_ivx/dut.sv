module top(input a, output b);
  integer iv = 1 + 1;
  buf #(iv, 2) g (b, a);
endmodule
