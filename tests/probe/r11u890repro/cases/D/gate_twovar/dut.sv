module top(input a, output b);
  integer iv;
  not #(iv,2) g (b, a);
endmodule
