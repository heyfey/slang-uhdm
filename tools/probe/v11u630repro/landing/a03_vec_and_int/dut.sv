module dut #(parameter [3:0] G = 9, parameter int H = 5) (output logic [127:0] w);
  assign w = {G, H};
endmodule
