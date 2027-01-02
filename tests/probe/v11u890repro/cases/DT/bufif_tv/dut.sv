module top(input a, output b);
  time tv;
  bufif1 #(tv) g (b, a, a);
endmodule
