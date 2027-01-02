module top(input a, output b);
  time tv;
  buf #(tv) g (b, a);
endmodule
