module top(input a, output b);
  parameter P = 2;
  buf #(P) g (b, a);
endmodule
