module top(input a, output b);
  parameter P = 2;
  nmos #(P+1) g (b, a, a);
endmodule
