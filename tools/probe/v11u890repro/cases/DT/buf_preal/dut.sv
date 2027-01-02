module top(input a, output b);
  buf #(0.1) g (b, a);
endmodule
