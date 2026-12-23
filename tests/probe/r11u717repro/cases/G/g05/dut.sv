module dut (input logic [3:0] hv, output logic [5:0] o0, output logic [1:0] o1);
  typedef struct packed { logic h; logic [1:0] i; logic [2:0] a; } pick_t;
  pick_t pick [4];
  logic [1:0] q [4];
  for (genvar k = 0; k < 4; k++) begin : g_leaf
    pick_t pp; assign pp = '{h: hv[k], i: 2'(k), a: 3'd0}; assign pick[k] = pp;
  end
  assign o0 = pick[1];
  assign o1 = q[1];
endmodule
