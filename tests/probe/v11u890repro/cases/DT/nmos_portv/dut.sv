module top(input a, input [3:0] d, output b);
  nmos #d g (b, a, a);
endmodule
