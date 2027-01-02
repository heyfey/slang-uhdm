module top(input a, output b);
  integer iv = 1;
  buf #(iv:2:3) g (b, a);
endmodule
