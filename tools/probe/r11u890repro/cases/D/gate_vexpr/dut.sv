module top(input a, output b);
  integer iv;
  not #(iv+1) g (b, a);
endmodule
