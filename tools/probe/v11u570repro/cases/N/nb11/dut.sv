// the depth-two read in a generate condition and a localparam
package cfgp;
  typedef struct packed { int unsigned LEN; int unsigned WID; } lane_s;
  typedef struct packed { int unsigned NUM; lane_s LANE; } top_s;
  localparam top_s DEFCFG = '{NUM: 2, LANE: '{LEN: 4, WID: 16}};
  localparam top_s ALTCFG = '{NUM: 3, LANE: '{LEN: 5, WID: 24}};
endpackage
module leaf #(parameter cfgp::top_s P = cfgp::DEFCFG) (output logic [7:0] o);
  localparam int unsigned L = P.LANE.LEN;
  if (P.LANE.WID > 16) begin : g
    assign o = 8'(L);
  end else begin : h
    assign o = '0;
  end
endmodule
module top (output logic [7:0] o);
  leaf #(.P(cfgp::ALTCFG)) u (.o);
endmodule
