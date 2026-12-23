module dut #(parameter int N = 2) (input logic [3:0] x, output logic [3:0] y);
  for (genvar i = 0; i < N; i++) begin : g
    logic [3:0] r;
    assign r = x ^ i;
  end
  wire [3:0] w = g[N-1].r ^ x;
  assign y = w;
endmodule
