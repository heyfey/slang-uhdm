localparam D = 16;
module m(input clk);
  for (genvar i = 0; i < 3; i++) begin : g
    logic [3:0] r[D];
  end
endmodule
