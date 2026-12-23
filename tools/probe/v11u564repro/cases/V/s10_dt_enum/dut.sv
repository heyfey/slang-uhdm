// pass 564 verifier grid V s10_dt_enum (§ typeOpDataTypeIsInner564); README: tools/probe/v11u564repro/README.md
module dut(output logic [7:0] z);
  var type(enum logic [1:0] {A, B}) t;
  assign t = B;
  assign z = 8'(t);
endmodule
