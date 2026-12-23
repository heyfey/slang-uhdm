module dut (input logic [7:0] hv, input logic [2:0] s, input logic [2:0] t, input logic c,
            output logic [9:0] o);
  typedef struct packed { logic h; logic [1:0] i; } pick_t;
  pick_t pick [8];
  for (genvar k = 0; k < 8; k++) begin : g_leaf
    assign pick[k] = '{h: hv[k], i: 2'd1};
  end
  if (1) begin : gb
    assign o[0] = pick[s-1].h;
    assign o[1] = pick[s*2].h;
    assign o[2] = pick[s<<1].h;
    assign o[3] = pick[s^t].h;
    assign o[4] = pick[~s].h;
    assign o[5] = pick[c ? s : t].h;
    assign o[6] = pick[{s[0], t[1:0]}].h;
    assign o[7] = pick[3'(s+t)].h;
    assign o[8] = pick[(s+1)].h;
    assign o[9] = pick[s+t+1].i[0];
  end
endmodule
