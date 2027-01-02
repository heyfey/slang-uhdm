module top(input a, output b);
  reg [3:0] iv = 2;
  wire [1:0] bb;
  bufif1 #iv g[1:0] (bb, {a, a}, {a, a});
endmodule
