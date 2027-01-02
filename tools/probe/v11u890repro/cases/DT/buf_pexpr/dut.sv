module top(input a, output b);
  parameter P = 2;
  buf #(P+1) g (b, a);
endmodule
