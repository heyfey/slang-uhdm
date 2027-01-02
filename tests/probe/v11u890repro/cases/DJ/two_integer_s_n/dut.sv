module top(input a, output b);
  integer signed iv;
  buf #(iv, 2) g (b, a);
endmodule
