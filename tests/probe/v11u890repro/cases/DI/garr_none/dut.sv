module top(input a, output b);
  integer iv;
  wire [1:0] bb;
  buf #iv g[1:0] (bb, {a, a});
endmodule
