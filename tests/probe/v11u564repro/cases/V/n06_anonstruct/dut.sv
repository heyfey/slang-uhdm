// pass 564 verifier grid V n06_anonstruct (§ typeOpNameTakesDeclTs564); README: tools/probe/v11u564repro/README.md
module dut(output logic [7:0] z);
  struct packed { logic a; logic [2:0] b; } s;
  var type(s) t;
  assign s = 4'h5;
  assign t = s;
  assign z = 8'(t);
endmodule
