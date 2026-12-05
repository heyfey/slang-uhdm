// § genCaCastOrphanOperandNames577 (residue of pass v11u577: tools/probe/v11u577repro/README.md)
typedef logic [3:0] n_t;
module dut(input logic [15:0] x, output n_t y [2]);
  for (genvar s = 0; s < 2; s++) begin : g
    assign y[s] = n_t'(x[s*4 +: 4]);
  end
endmodule
