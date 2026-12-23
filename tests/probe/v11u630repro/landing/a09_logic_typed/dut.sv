module dut #(parameter logic [3:0] G = 4'd9, parameter logic [3:0] H = 4'd6) (output logic [15:0] w);
  assign w = {G, H};
endmodule
