module top #(parameter int W = 5) (input logic [W-1:0] a, output logic z);
  logic [W-1:0] m [2];
  assign m[0] = a; assign m[1] = a;
  always_comb begin z = 0; foreach (m[j]) z ^= m[j][0]; end
endmodule
