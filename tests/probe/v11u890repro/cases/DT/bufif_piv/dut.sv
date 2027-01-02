module top(input a, output b);
  integer iv = 1;
  bufif1 #(iv) g (b, a, a);
endmodule
