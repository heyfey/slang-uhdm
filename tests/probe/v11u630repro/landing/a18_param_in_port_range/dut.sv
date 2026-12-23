module dut #(parameter int WD = 8, parameter [3:0] G = 9) (output logic [WD-1:0] w);
  assign w = {G, 4'd6};
endmodule
