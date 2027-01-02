module top(input a, output b);
  integer iv = 1;
  and #(top.iv) g (b, a, a);
endmodule
