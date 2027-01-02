module top(input a, output b);
  buf #(5) g (b, a);
endmodule
