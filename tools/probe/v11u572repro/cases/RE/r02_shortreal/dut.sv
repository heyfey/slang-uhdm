// v11u572 § realParamReuseKeepsSize572: attack case
module dut (output logic [31:0] o);
  localparam shortreal R = 1.5;
  assign o = R;
endmodule
