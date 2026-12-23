module dut (input logic x, input logic [2:0] y, output logic [5:0] o);
  typedef struct packed { logic h; logic [1:0] i; logic [2:0] a; } pick_t;
  for (genvar k = 0; k < 3; k++) begin : g_leaf
    pick_t pp;
    assign pp = '{h: x, i: 2'(k), a: y};
  end
  assign o = g_leaf[1].pp;
endmodule
