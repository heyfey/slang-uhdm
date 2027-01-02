module top(input a, output b);
  parameter P = 2;
  not #(P+1) g (b, a);
endmodule
