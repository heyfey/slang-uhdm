module top(input a, output b);
  time tv;
  and #(tv) g (b, a, a);
endmodule
