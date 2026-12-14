module dut (input logic x, input logic [2:0] y, input logic [3:0] hv, output logic [5:0] o, output logic [1:0] o1);
  typedef struct packed { logic h; logic [1:0] i; logic [2:0] a; } pick_t;
  localparam int P = 2;
  pick_t pick [4];
  logic [1:0] q [4];
  for (genvar k = 0; k < 4; k++) begin : g_leaf
    assign pick[k] = '{h: x, i: 2'(k) + 2'd1, a: y};
  end
  assign o = pick[1];
  assign o1 = q[1];
endmodule
