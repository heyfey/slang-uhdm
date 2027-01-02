module top(input a, output b);
  buf #(1,2) g (b, a);
endmodule
