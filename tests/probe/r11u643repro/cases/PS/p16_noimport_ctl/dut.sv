// phantomKeepsImportUnderNamedParent643: grid PS p16_noimport_ctl
module mid #(parameter int unsigned W = 9) (output logic [31:0] y);
  assign y = W;
endmodule
module dut #(parameter int unsigned W = 7) (output logic [31:0] y);
  mid u_mid (.y(y));
endmodule
