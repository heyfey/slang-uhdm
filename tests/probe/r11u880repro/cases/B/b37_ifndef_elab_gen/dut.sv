module m (input [3:0] a, output [3:0] b [3]);
  for (genvar i = 0; i < 3; i++) begin : g
`ifndef X assign b[i] = a; `endif
  end
endmodule
