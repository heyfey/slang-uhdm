module dut #(parameter [3:0] G = 9, localparam [3:0] H = G + 1) (output logic [15:0] w);
  assign w = {G, H};
endmodule
