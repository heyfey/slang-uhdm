module dut (output logic [63:0] o);
  typedef logic [3:0] ent_t;
  typedef ent_t [15:0] map_t;
  for (genvar g = 0; g < 2; g++) begin : gb
    localparam map_t P = 64'h0123456789abcdef + g;
  end
  assign o = gb[1].P;
endmodule
