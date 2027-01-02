module top(input a, output b);
  shortreal iv = 1.0;
  buf #(iv, 2) g (b, a);
endmodule
