module dut #(parameter [3:0] G = 9) (output logic [7:0] w);
  assign w = {G[3], G[0], 2'b10};
endmodule
