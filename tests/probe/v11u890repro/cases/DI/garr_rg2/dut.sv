module top(input a, output b);
  reg [3:0] iv = 2;
  wire [1:0] bb;
  buf #iv g[1:0] (bb, {a, a});
endmodule
