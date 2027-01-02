module top(input a, output b);
  nmos #(1,2) g (b, a, a);
endmodule
