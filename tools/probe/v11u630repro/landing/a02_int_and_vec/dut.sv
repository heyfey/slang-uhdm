module dut #(parameter int G = 5, parameter [3:0] H = 9) (output logic [127:0] w);
  assign w = {G, H};
endmodule
