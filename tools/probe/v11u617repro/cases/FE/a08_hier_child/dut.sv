module kid #(parameter int W = 5) (input logic [W-1:0] a);
  logic [W-1:0] r;
  assign r = a;
endmodule
module top (input logic [6:0] a, output logic z);
  kid #(.W(7)) u (.a(a));
  always_comb begin z = 0; foreach (u.r[k]) z ^= u.r[k]; end
endmodule
