module dut #(parameter signed [3:0] G = -3, parameter [3:0] H = 9) (output logic [15:0] w);
  assign w = {G, H};
endmodule
