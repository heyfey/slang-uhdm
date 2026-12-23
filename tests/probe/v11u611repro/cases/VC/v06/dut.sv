module dut #(parameter int N = 2, parameter int K = 1) (input logic [3:0] x, output logic [7:0] y);
  for (genvar i = 0; i < N; i++) begin : g
    logic [3:0] r;
    assign r = x ^ i;
  end
  assign y[3:0] = ~g[K].r;
  assign y[7:4] = x;
endmodule
