localparam D = 16;
module m(input clk);
  if (1) begin : a
    for (genvar i = 0; i < 2; i++) begin : b
      logic [3:0] r[D];
    end
  end
endmodule
