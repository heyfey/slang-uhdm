localparam D = 16;
module s(input clk);
  logic [3:0] r[D];
endmodule
module m(input clk);
  for (genvar i = 0; i < 3; i++) begin : g
    s u(clk);
  end
endmodule
