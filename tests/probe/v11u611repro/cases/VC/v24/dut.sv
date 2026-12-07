module dut #(parameter int N = 2, parameter int K = 1) (input logic [3:0] x, output logic [3:0] y, output logic [3:0] z);
  for (genvar i = 0; i < N; i++) begin : g
    logic [3:0] r;
    assign r = x ^ i;
  end
  assign {y, z} = ~{g[K].r, x};
endmodule
