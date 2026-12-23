// pass 564 verifier grid V s13_hdr_dt_signed (§ typeOpDataTypeIsInner564); README: tools/probe/v11u564repro/README.md
module dut #(parameter type T = type(logic signed [3:0])) (output logic [7:0] z);
  T x;
  assign x = -4'sd3;
  assign z = 8'(x);
endmodule
