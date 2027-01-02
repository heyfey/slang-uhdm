module top(input a, output b);
  parameter P = 2;
  parameter Q = 3;
  assign #(P,Q) b = a;
endmodule
