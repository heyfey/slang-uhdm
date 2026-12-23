module kid #(parameter int W = 5) (input logic [W-1:0] a, output logic z);
  always_comb begin z = 0; foreach (a[k]) z ^= a[k]; end
endmodule
module top (input logic [7:0] a, output logic z1, z2, z3);
  kid #(.W(2)) u1 (.a(a[1:0]), .z(z1));
  kid #(.W(8)) u2 (.a(a), .z(z2));
  kid u3 (.a(a[4:0]), .z(z3));
endmodule
