package tab_pkg;
  typedef struct packed {
    logic [3:0] hi;
    logic [3:0] lo;
    logic       on;
  } rng_t;
  parameter int N = 3;
  parameter rng_t [N-1:0] Tab = '{
    '{hi: 4'd11, lo: 4'd8, on: 1'b1},
    '{hi: 4'd7,  lo: 4'd4, on: 1'b0},
    '{hi: 4'd3,  lo: 4'd0, on: 1'b1}
  };
endpackage
module top
  import tab_pkg::*;
(
  input  logic [11:0] a,
  output logic [11:0] y,
  output logic [11:0] z,
  output logic [3:0]  w,
  output logic [3:0]  v
);
  localparam rng_t [1:0] Loc = '{'{hi: 4'd3, lo: 4'd2, on: 1'b1}, '{hi: 4'd1, lo: 4'd0, on: 1'b0}};
  for (genvar k = 0; k < N; k++) begin : g
    if (Tab[k].on) begin : g_on
      assign y[Tab[k].hi:Tab[k].lo] = a[Tab[k].hi:Tab[k].lo];
      assign z[Tab[k].lo +: 4] = ~a[Tab[k].lo +: 4];
    end else begin : g_off
      assign y[Tab[k].lo +: Tab[k].hi - Tab[k].lo + 1] = '0;
      assign z[tab_pkg::Tab[k].hi -: 4] = a[tab_pkg::Tab[k].hi -: 4];
    end
  end
  assign w[Loc[1].hi:Loc[1].lo] = a[Tab[1].hi -: 2];
  assign w[Loc[0].hi:Loc[0].lo] = a[Tab[0].lo +: 2];
  always_comb begin
    v = '0;
    v[Loc[1].lo +: 2] = a[Tab[2].lo +: 2];
  end
endmodule
