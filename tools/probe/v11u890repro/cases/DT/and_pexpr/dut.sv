module top(input a, output b);
  parameter P = 2;
  and #(P+1) g (b, a, a);
endmodule
