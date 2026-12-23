typedef struct packed { logic [3:0] p; logic [3:0] q; } s_t;
module top(input s_t a, output logic y);
  for (genvar i = 0; i < 2; i++) begin : g s_t w; assign w = a; end
  assign y = g[1].w.q[1];
endmodule
