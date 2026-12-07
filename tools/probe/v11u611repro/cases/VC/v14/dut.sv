module dut #(parameter int N = 2, parameter int K = 1) (input logic [3:0] x, output logic [3:0] y);
  typedef struct packed { logic [3:0] f; } s_t;
  for (genvar i = 0; i < N; i++) begin : g
    s_t s;
    assign s.f = x ^ i;
  end
  assign y = ~g[K].s.f;
endmodule
