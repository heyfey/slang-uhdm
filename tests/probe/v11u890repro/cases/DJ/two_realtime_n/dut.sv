module top(input a, output b);
  realtime iv;
  buf #(iv, 2) g (b, a);
endmodule
