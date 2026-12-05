// § genCaCastOrphanOperandNames577 (residue of pass v11u577: tools/probe/v11u577repro/README.md)
// The indexed part select's base is an array element.
module dut(input logic [15:0] x [2], output logic [3:0] y [2]);
  for (genvar s = 0; s < 2; s++) begin : g
    assign y[s] = 4'(x[s][s*4 +: 4]);
  end
endmodule
