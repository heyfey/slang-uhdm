module top(input a, output b);
  parameter P = 2;
  parameter Q = 3;
  and #(P,Q) g (b, a, a);
endmodule
