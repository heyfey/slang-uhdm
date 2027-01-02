module top(input a, output b);
  bufif1 #(1:2:3) g (b, a, a);
endmodule
