module top(input a, output b);
  integer iv;
  buf #(iv) g (b, a);
endmodule
