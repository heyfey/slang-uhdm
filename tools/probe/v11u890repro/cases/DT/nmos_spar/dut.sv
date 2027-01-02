module top(input a, output b);
  specparam SP = 5;
  nmos #SP g (b, a, a);
endmodule
