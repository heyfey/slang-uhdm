module top(input a, output b);
  integer iv = 1;
  bufif1 #(top.iv) g (b, a, a);
endmodule
