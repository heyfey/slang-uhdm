// pass 564 verifier grid V n20_inout (§ typeOpNameTakesDeclTs564); README: tools/probe/v11u564repro/README.md
module dut(inout wire [3:0] io, output logic [7:0] z);
  var type(io) t;
  assign t = io;
  assign z = 8'(t);
endmodule
