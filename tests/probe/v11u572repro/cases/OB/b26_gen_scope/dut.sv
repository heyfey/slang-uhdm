// v11u572 § untypedOneBitLitNoSetRange572: attack case
module dut (output int o);
  if (1) begin : g
    localparam P = 1'b1;
    assign o = P;
  end
endmodule
