module top(input a, output b);
  wire [3:0] iv = 3;
  wire [1:0] bb;
  nmos #iv g[1:0] (bb, {a, a}, {a, a});
endmodule
