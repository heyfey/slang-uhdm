// v11u572 § realParamReuseKeepsSize572: attack case
module dut #(parameter real R = 0.75) (output logic [31:0] o);
  assign o = R;
endmodule
