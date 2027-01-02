module top(input a, output b);
  reg [3:0] iv = 2;
  wire [1:0] bb;
  nmos #iv g[1:0] (bb, {a, a}, {a, a});
endmodule
