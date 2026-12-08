module top (a, z);
  parameter W = 5;
  input [W-1:0] a;
  output reg z;
  always @* begin z = 0; foreach (a[k]) z = z ^ a[k]; end
endmodule
