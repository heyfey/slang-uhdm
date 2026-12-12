module dut (input logic [6:0] hv, input logic [2:0] s, output logic [2:0] o);
  typedef struct packed { logic h; logic [1:0] i; } pick_t;
  typedef struct packed { pick_t [3:0] w; } m_t;
  pick_t pick [7];
  m_t m;
  function automatic logic [2:0] f(input logic [2:0] a); return a; endfunction
  for (genvar k = 0; k < 7; k++) begin : g_leaf
    assign pick[k] = '{h: hv[k], i: 2'd1};
  end
  assign m = '0;
  if (1) begin : gb
    assign o[0] = pick[s+1].h & pick[s].h;
  end
endmodule
