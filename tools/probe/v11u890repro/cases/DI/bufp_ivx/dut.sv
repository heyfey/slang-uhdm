module top(input a, output b);
  integer iv = 1 + 1;
  buf #(iv) g (b, a);
endmodule
