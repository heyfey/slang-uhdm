module dut #(parameter [3:0] G = 9, parameter [3:0] H = 6) (output logic [7:0] w, output logic [7:0] v);
  assign w = {G, H};
  assign v = {H, G};
endmodule
