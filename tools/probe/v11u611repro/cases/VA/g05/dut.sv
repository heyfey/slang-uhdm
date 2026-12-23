module dut #(parameter int W = 4, parameter type d_t = logic [W-1:0]) (input logic [W:0] x, output logic [W:0] y);
  if (W > 0) begin : g
    struct packed { d_t a; logic b; } v;
  end
  assign y = x;
endmodule
