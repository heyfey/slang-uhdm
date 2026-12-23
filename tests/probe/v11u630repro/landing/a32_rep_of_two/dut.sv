module dut #(parameter [1:0] G = 1, parameter [1:0] H = 2) (output logic [7:0] w);
  assign w = {{2{G}}, H, 2'b00};
endmodule
