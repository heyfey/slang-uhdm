module top #(parameter int W = 5) (input logic [W-1:0] a, output logic z);
  logic [W-1:0] p1, p2;
  assign p1 = a; assign p2 = ~a;
  always_comb begin z = 0; foreach (p2[k]) z ^= p2[k]; end
endmodule
