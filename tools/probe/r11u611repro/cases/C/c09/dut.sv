module dut #(parameter int N = 2) (input logic [3:0] x, output logic [3:0] y);
  for (genvar i = 0; i < N; i++) begin : g
    logic [3:0] r;
    assign r = x ^ i;
  end
  for (genvar j = 0; j < 1; j++) begin : h
    assign y = g[N-1].r ^ x;
  end
endmodule
