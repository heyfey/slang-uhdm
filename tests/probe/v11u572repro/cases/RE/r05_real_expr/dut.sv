// v11u572 § realParamReuseKeepsSize572: attack case
module dut (output logic [31:0] o);
  localparam real A = 1.5;
  localparam real R = A * 2.5;
  assign o = R;
endmodule
