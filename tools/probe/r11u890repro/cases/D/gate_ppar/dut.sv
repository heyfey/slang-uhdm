module top(input a, output b);
  parameter P = 2;
  not #(P) g (b, a);
endmodule
