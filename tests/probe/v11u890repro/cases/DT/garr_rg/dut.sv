module top(input a, output b);
  reg [3:0] rg;
  wire [1:0] bb;
  not #rg g[1:0] (bb, {a, a});
endmodule
