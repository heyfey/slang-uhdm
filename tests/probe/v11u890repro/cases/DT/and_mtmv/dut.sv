module top(input a, output b);
  integer iv = 1;
  and #(iv:2:3) g (b, a, a);
endmodule
