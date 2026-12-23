module dut #(parameter [3:0] G = 9, parameter [3:0] H = 6) (output wire [7:0] w);
  assign w = {G, H};
endmodule
