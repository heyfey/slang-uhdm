// pass 564 verifier grid V s08_dt_integer (§ typeOpDataTypeIsInner564); README: tools/probe/v11u564repro/README.md
module dut(output logic [7:0] z);
  var type(integer) t;
  assign t = 3;
  assign z = 8'(t);
endmodule
