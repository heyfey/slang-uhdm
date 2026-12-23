// v11u572 § realParamReuseKeepsSize572: attack case
module dut (output logic o);
  localparam real R = 0.5;
  assign o = R;
endmodule
