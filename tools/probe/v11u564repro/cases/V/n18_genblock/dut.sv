// pass 564 verifier grid V n18_genblock (§ typeOpNameTakesDeclTs564); README: tools/probe/v11u564repro/README.md
module dut(output logic [7:0] z);
  logic [3:0] x;
  assign x = 4'h3;
  if (1) begin : g
    var type(x) t;
    assign t = x;
    assign z = 8'(t);
  end
endmodule
