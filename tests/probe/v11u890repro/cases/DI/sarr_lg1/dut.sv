module top(input a, output b);
  logic [3:0] iv = 4'd1;
  wire [1:0] bb;
  nmos #iv g[1:0] (bb, {a, a}, {a, a});
endmodule
