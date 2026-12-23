// pass 564 verifier grid V s07_dt_bitvec (§ typeOpDataTypeIsInner564); README: tools/probe/v11u564repro/README.md
module dut(output logic [7:0] z);
  var type(bit [5:0]) t;
  assign t = 6'h3;
  assign z = 8'(t);
endmodule
