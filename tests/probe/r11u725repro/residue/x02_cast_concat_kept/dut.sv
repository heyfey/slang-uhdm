package pk;
  parameter logic [199:0] P = {
    96'(80'hA5_0123456789ABCDEF_FE),
    104'(72'h98_76543210_0F1E2D3C)
  };
endpackage
module dut (output logic [7:0] o);
  assign o = 8'h0;
endmodule
