module dut #(parameter int N = 2) (input logic [3:0] x, output logic [3:0] y);
  typedef enum int {A0, A1} e_t;
  for (genvar i = 0; i < N; i++) begin : g
    logic [3:0] r;
    assign r = x ^ i;
  end
  assign y = ~g[A1].r;
endmodule
