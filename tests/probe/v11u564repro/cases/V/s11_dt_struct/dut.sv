// pass 564 verifier grid V s11_dt_struct (§ typeOpDataTypeIsInner564); README: tools/probe/v11u564repro/README.md
module dut(output logic [7:0] z);
  var type(struct packed { logic a; logic [2:0] b; }) t;
  assign t = 4'h5;
  assign z = 8'(t);
endmodule
