module dut #(parameter bit G = 1, parameter byte H = 7) (output logic [15:0] w);
  assign w = {G, H};
endmodule
