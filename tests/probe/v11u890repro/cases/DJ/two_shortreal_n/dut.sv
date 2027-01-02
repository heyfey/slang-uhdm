module top(input a, output b);
  shortreal iv;
  buf #(iv, 2) g (b, a);
endmodule
