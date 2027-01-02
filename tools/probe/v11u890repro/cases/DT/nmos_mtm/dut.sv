module top(input a, output b);
  nmos #(1:2:3) g (b, a, a);
endmodule
