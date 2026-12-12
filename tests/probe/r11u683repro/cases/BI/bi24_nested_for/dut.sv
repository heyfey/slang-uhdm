module sub (input logic a, output logic y); assign y = a; endmodule
module dut (input logic [6:0] hv, input logic [2:0] s, output logic [2:0] o);
  typedef struct packed { logic h; logic [1:0] i; } pick_t;
  pick_t pick [7];
  pick_t q [7];
  for (genvar k = 0; k < 7; k++) begin : g_leaf
    assign pick[k] = '{h: hv[k], i: 2'd1};
  end
  for (genvar n = 0; n < 2; n++) begin : gb
    for (genvar m = 0; m < 2; m++) begin : gc
      assign o[n] = pick[n+m].h;
    end
  end
endmodule
