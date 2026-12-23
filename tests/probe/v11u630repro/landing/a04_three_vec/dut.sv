module dut #(parameter [1:0] G = 1, parameter [2:0] H = 5, parameter [3:0] K = 9) (output logic [15:0] w);
  assign w = {G, H, K};
endmodule
