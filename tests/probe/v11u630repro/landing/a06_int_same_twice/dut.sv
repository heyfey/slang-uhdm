module dut #(parameter int G = 5) (output logic [127:0] w);
  assign w = {G, G};
endmodule
