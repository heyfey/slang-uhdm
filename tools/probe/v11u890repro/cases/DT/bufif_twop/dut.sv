module top(input a, output b);
  parameter P = 2;
  parameter Q = 3;
  bufif1 #(P,Q) g (b, a, a);
endmodule
