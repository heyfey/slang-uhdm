module dut #(parameter int N = 2, parameter int K = 1) (input logic [3:0] x, output logic [3:0] y);
  for (genvar i = 0; i < N; i++) begin : g
    logic [3:0] r;
    assign r = x ^ i;
  end
  assign y = g[0].r ^ g[K].r;
endmodule
module top(input logic [3:0] x, output logic [3:0] y, output logic [3:0] z);
  dut u1(.x(x), .y(y));
  dut #(.N(3), .K(2)) u2(.x(x), .y(z));
endmodule
