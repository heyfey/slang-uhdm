// § genCaCastOrphanOperandNames577 (residue of pass v11u577: tools/probe/v11u577repro/README.md)
module dut(input logic [15:0] x, output logic signed [3:0] y [2]);
  for (genvar s = 0; s < 2; s++) begin : g
    assign y[s] = signed'(x[s*4 +: 4]);
  end
endmodule
