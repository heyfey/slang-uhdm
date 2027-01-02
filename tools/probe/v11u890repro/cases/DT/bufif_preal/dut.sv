module top(input a, output b);
  bufif1 #(0.1) g (b, a, a);
endmodule
