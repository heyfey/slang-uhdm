// pass 564 verifier grid V s12_lparam_dt_int (§ typeOpDataTypeIsInner564); README: tools/probe/v11u564repro/README.md
module dut(output logic [7:0] z);
  localparam type T = type(int);
  T x;
  assign x = -3;
  assign z = 8'(x);
endmodule
