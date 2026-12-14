module dut (input logic x, output logic [1:0] o);
  logic [1:0] q [3][2];
  for (genvar k = 0; k < 3; k++) begin : g_leaf
    assign q[k] = '{2'(k), 2'd0};
  end
  assign o = q[1][0];
endmodule
