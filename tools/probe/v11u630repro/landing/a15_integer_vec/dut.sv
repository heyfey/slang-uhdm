module dut #(parameter integer G = 5, parameter [3:0] H = 9) (output logic [63:0] w);
  assign w = {G, H};
endmodule
