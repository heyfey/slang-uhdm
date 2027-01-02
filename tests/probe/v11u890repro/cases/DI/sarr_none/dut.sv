module top(input a, output b);
  integer iv;
  wire [1:0] bb;
  nmos #iv g[1:0] (bb, {a, a}, {a, a});
endmodule
