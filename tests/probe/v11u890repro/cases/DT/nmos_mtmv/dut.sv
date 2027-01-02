module top(input a, output b);
  integer iv = 1;
  nmos #(iv:2:3) g (b, a, a);
endmodule
