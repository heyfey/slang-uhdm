// § genCaCastOrphanOperandNames577 (residue of pass 577: tools/probe/r11u577repro/README.md)
// The cast's operand is an operation over references.
module dut(input logic [7:0] x, z, output logic [3:0] y [2]);
  for (genvar s = 0; s < 2; s++) begin : g
    assign y[s] = 4'(x + z);
  end
endmodule
