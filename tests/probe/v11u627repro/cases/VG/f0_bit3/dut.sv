
module dut #(parameter type PT = bit [2:0]) (output logic y);
  PT [1:0] bus;
  assign bus = '0;
  assign y = bus[1][0];
endmodule
