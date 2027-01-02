module top(input a, output b);
  integer iv = 1;
  buf #(top.iv) g (b, a);
endmodule
