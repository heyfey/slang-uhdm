typedef logic [7:0] T;
module dut(output logic [7:0] y);
  localparam T [3:0] P = '{8'd1, 8'd2, 8'd3, 8'd4};
  always_comb begin
    y = '0;
    foreach (P[i]) y ^= P[i];
  end
endmodule
