// pass 564 verifier grid V n19_shadowgen (§ typeOpNameTakesDeclTs564); README: tools/probe/v11u564repro/README.md
module dut(output logic [7:0] z);
  logic [3:0] x;
  assign x = 4'h3;
  if (1) begin : g
    logic [5:0] x;
    var type(x) t;
    assign x = 6'h3;
    assign t = x;
    assign z = 8'(t);
  end
endmodule
