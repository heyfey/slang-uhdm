module top(input a, output b);
  parameter P = 2;
  parameter Q = 3;
  nmos #(P,Q) g (b, a, a);
endmodule
