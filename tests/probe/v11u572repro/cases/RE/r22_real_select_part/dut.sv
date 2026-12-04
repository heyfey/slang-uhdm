// v11u572 § realParamReuseKeepsSize572: attack case
module dut (output logic [31:0] o);
  localparam real R = 1.5;
  assign o[15:0] = R;
  assign o[31:16] = '0;
endmodule
