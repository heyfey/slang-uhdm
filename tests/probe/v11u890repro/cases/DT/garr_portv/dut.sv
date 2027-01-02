module top(input a, input [3:0] d, output b);
  wire [1:0] bb;
  not #d g[1:0] (bb, {a, a});
endmodule
