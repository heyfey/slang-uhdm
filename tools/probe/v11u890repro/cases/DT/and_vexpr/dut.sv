module top(input a, output b);
  integer iv = 1;
  and #(iv+1) g (b, a, a);
endmodule
