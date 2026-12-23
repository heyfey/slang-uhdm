module dut #(parameter shortint G = 5, parameter shortint H = 9) (output logic [63:0] w);
  assign w = {G, H};
endmodule
