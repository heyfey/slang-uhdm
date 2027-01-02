module top(input a, output b);
  time tv;
  not #(tv) g (b, a);
endmodule
