module dut #(parameter [3:0] G = 9, parameter int H = 6) (output logic [15:0] w);
  assign w = {G, !H, 3'b101, &G, G[0] == 1'b1};
endmodule
