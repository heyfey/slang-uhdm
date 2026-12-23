module sub #(parameter type T = logic [3:0]) (input T [3:0] d, output logic y);
  always_comb begin
    y = 1'b0;
    foreach (d[i]) y = y ^ d[i][0];
  end
endmodule
module dut (input logic [31:0] b, output logic [1:0] yb);
  for (genvar g = 0; g < 2; g++) begin : gl
    sub #(.T(logic [g*4+3:0])) u (.d(b[g*16 +: 16]), .y(yb[g]));
  end
endmodule
