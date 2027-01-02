module top(input a, output b);
  integer iv = 1;
  nmos #(top.iv) g (b, a, a);
endmodule
