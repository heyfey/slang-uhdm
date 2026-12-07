module dut #(parameter int W = 4, parameter type d_t = logic [W-1:0]) (input logic [W:0] x, output logic [W:0] y);
  typedef struct packed { d_t a; logic b; } s_t;
  if (W > 0) begin : g
    s_t v;
  end
  assign y = x;
endmodule
