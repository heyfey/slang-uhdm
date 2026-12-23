module dut #(parameter [1:0] G = 1) (output logic [7:0] w);
  assign w = {G, G};
endmodule
