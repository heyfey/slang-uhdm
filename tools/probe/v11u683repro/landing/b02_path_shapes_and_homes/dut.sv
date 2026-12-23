module ch (input logic [5:0] hv, input logic [1:0] s, input logic [1:0] t, input logic clk,
           output logic [6:0] o);
  typedef struct packed { logic h; logic [1:0] i; } pick_t;
  typedef struct packed { pick_t [3:0] w; logic v; } m_t;
  pick_t pick [4];
  pick_t [3:0] pk;
  pick_t two [4][4];
  m_t m;
  m_t ma [4];
  pick_t wr [4];
  assign m = {hv, hv, 1'b0};
  assign pk = {hv, hv};
  for (genvar k = 0; k < 4; k++) begin : g_leaf
    assign pick[k] = '{h: hv[k], i: 2'd1};
    assign ma[k] = '0;
    for (genvar j = 0; j < 4; j++) begin : g_in
      assign two[k][j] = '{h: hv[j], i: 2'd2};
    end
  end
  for (genvar k = 0; k < 1; k++) begin : gf
    if (1) begin : gi
      assign o[0] = pick[s+1].h;
      assign o[1] = pk[s+1].h;
      assign o[2] = two[s+1][t-1].h;
      assign o[3] = m.w[s+1].h;
      assign o[4] = ma[s+1].w[t+1].h;
      always_comb wr[s+1].h = hv[0];
      always_ff @(posedge clk) o[5] <= pick[t+1].h;
    end
  end
  assign o[6] = pick[s+1].h;
endmodule
module top(input logic [5:0] hv, input logic [1:0] s, input logic [1:0] t, input logic clk,
           output logic [6:0] o0, output logic [6:0] o1);
  ch c0(.hv(hv), .s(s), .t(t), .clk(clk), .o(o0));
  ch c1(.hv(~hv), .s(t), .t(s), .clk(clk), .o(o1));
endmodule
