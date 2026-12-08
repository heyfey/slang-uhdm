module kid #(parameter W = 5) (input [W-1:0] a, output reg z);
  always @* begin z = 0; foreach (a[k]) z = z ^ a[k]; end
endmodule
module top (input [7:0] a, output z1, z2);
  kid #(.W(3)) u1 (.a(a[2:0]), .z(z1));
  kid #(.W(8)) u2 (.a(a), .z(z2));
endmodule
