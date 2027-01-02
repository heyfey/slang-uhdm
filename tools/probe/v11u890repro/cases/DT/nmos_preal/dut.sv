module top(input a, output b);
  nmos #(0.1) g (b, a, a);
endmodule
