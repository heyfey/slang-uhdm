// pkgQualVsIpsColons547: v11u547 attack PQ/f12_local_vs_ctl
module dut(output logic [3:0] o);
  localparam logic [3:0][15:0] RC = {16'h0123, 16'hfedc, 16'h1111, 16'h2222};
  assign o = RC[3][8 +: 4];
endmodule
