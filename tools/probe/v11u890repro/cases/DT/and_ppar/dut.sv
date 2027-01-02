module top(input a, output b);
  parameter P = 2;
  and #(P) g (b, a, a);
endmodule
