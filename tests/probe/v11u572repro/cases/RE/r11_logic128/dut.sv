// v11u572 § realParamReuseKeepsSize572: attack case
module dut (output logic [127:0] o);
  localparam real R = 1.5;
  assign o = R;
endmodule
