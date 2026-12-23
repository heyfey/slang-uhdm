module dut (input logic [6:0] hv, output logic [2:0] o);
  typedef struct packed { logic h; logic [1:0] i; } pick_t;
  pick_t [6:0] pick;
  for (genvar k = 0; k < 7; k++) begin : g_leaf
    assign pick[k] = '{h: hv[k], i: 2'd1};
  end
  for (genvar n = 0; n < 3; n++) begin : g_pick
    assign o[n] = pick[2*n+1].h;
  end
endmodule
