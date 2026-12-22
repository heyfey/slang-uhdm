localparam D = 16;
module s(input clk);
  logic [7:0] q[D];
endmodule
module m(input clk);
  s u(clk);
  logic [7:0] w[D];
endmodule
