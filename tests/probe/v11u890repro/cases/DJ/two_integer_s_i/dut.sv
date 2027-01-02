module top(input a, output b);
  integer signed iv = 1;
  buf #(iv, 2) g (b, a);
endmodule
