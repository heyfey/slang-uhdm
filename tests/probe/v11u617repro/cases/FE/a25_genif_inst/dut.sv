module kid #(parameter int W = 5) (input logic [W-1:0] a, output logic z);
  logic [W-1:0] t;
  assign t = a;
  always_comb begin z = 0; foreach (t[k]) z ^= t[k]; end
endmodule
module top #(parameter bit S = 1) (input logic [7:0] a, output logic z, z2);
  if (S) begin : gi
    kid #(.W(8)) u (.a(a), .z(z));
  end
  kid #(.W(3)) v (.a(a[2:0]), .z(z2));
endmodule
