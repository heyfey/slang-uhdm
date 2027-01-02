module top(input a, output b);
  parameter P = 2;
  nmos #(P) g (b, a, a);
endmodule
