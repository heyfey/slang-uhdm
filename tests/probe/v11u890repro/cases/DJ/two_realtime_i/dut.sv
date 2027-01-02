module top(input a, output b);
  realtime iv = 1.0;
  buf #(iv, 2) g (b, a);
endmodule
