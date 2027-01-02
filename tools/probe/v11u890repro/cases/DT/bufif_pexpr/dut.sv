module top(input a, output b);
  parameter P = 2;
  bufif1 #(P+1) g (b, a, a);
endmodule
