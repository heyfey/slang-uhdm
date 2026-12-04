// § realParamReuseKeepsSize572: a real literal with digit separators (RealLiteralSeparators R1)
module dut (output logic [31:0] o);
  localparam real R = 236.123_763_e-12;
  assign o = R;
endmodule
