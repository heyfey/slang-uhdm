module top(input a, output b);
  time tv;
  nmos #(tv) g (b, a, a);
endmodule
