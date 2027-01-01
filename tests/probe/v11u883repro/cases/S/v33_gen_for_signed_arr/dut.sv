module t(input logic [7:0] a, output logic [7:0] y);
  for (genvar i = 0; i < 3; i++) begin : g
    logic signed [7:0] m [2];
    assign m[0] = a + 8'(i);
  end
  assign y = g[0].m[0];
endmodule
