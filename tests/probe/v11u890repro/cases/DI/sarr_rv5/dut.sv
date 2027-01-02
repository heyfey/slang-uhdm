module top(input a, output b);
  real iv = 0.5;
  wire [1:0] bb;
  nmos #iv g[1:0] (bb, {a, a}, {a, a});
endmodule
