// phantomKeepsImportUnderNamedParent643: grid PS p37_port_range_name_noimport
module mid #(parameter int unsigned W = 9) (input logic [W:0] d, output logic [W:0] y);
  assign y = d;
endmodule
module dut #(parameter int unsigned W = 7) (input logic [9:0] d, output logic [9:0] y);
  mid u_mid (.d(d), .y(y));
endmodule
