module top(input a, output b);
  bufif1 #(1,2) g (b, a, a);
endmodule
