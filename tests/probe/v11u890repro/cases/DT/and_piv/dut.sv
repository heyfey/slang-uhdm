module top(input a, output b);
  integer iv = 1;
  and #(iv) g (b, a, a);
endmodule
