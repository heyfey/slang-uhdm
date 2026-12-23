module dut (input logic [6:0] hv, input logic [2:0] s, output logic o);
  typedef struct packed { logic h; logic [1:0] i; } pick_t;
  pick_t pick [7];
  for (genvar k = 0; k < 7; k++) begin : g_leaf
    assign pick[k] = '{h: hv[k], i: 2'd1};
  end
  assign o = pick[s+1].h;
endmodule
