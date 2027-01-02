module top(input a, output b);
  bufif1 #(5) g (b, a, a);
endmodule
