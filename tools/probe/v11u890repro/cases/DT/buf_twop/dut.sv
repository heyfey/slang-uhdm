module top(input a, output b);
  parameter P = 2;
  parameter Q = 3;
  buf #(P,Q) g (b, a);
endmodule
