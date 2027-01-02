module top(input a, output b);
  nmos #(5) g (b, a, a);
endmodule
