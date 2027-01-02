module top(input a, output b);
  real iv = 0.5;
  wire [1:0] bb;
  buf #iv g[1:0] (bb, {a, a});
endmodule
