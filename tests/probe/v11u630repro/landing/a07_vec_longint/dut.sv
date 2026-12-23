module dut #(parameter [1:0] G = 1, parameter longint H = 7) (output logic [127:0] w);
  assign w = {G, H};
endmodule
