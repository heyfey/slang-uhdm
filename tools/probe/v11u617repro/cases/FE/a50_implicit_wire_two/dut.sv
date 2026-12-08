module top #(parameter int W = 5) (input logic [W-1:0] a, output logic z);
  wire [W-1:0] n1, n2;
  assign n1 = a; assign n2 = ~a;
  always_comb begin z = 0; foreach (n2[k]) z ^= n2[k]; end
endmodule
