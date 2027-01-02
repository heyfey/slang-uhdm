module top(input a, output b);
  integer iv = 1;
  nmos #(iv+1) g (b, a, a);
endmodule
