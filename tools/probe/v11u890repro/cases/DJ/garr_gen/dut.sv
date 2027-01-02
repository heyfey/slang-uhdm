module top(input a, output b);
  reg [3:0] rg;
  wire [1:0] bb;
  if (1) begin : gg
    buf #rg g[1:0] (bb, {a, a});
  end
endmodule
