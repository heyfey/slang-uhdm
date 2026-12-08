
module dut #(parameter type PT = logic [4:0]) (output logic y);
  PT [1:0] bus;
  assign bus = '1;
  assign y = bus[1][0];
endmodule
