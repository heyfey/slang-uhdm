module kid #(parameter int W = 5) (input logic [W-1:0] a, output logic z);
  always_comb begin z = 0; foreach (a[k]) z ^= a[k]; end
endmodule
module top (input logic [7:0] a, output logic [1:0] z);
  for (genvar g = 0; g < 2; g++) begin : gl
    kid #(.W(4 + g)) u (.a(a[4+g-1:0]), .z(z[g]));
  end
endmodule
