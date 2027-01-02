module top(input a, output b);
  integer iv = 1;
  buf #(iv+1) g (b, a);
endmodule
