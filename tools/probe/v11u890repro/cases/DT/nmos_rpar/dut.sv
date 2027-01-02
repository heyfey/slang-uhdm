module top(input a, output b);
  parameter real RP = 1.5;
  nmos #(RP) g (b, a, a);
endmodule
