module dut #(parameter int W = 4, parameter type d_t = logic [W-1:0]) (input logic [W:0] x, output logic [W:0] y);
  typedef struct packed { d_t a; logic b; } s_t;
  s_t v;
  for (genvar i = 0; i < 1; i++) begin : g
    d_t q;
  end
  assign v = x;
  assign y = v;
endmodule
