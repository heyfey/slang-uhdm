module top(input a, output b);
  reg [3:0] rg;
  nmos #rg g (b, a, a);
endmodule
