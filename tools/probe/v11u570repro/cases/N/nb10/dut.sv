// the depth-two read in a range and a continuous assignment, not in a parameter
package cfgp;
  typedef struct packed { int unsigned LEN; int unsigned WID; } lane_s;
  typedef struct packed { int unsigned NUM; lane_s LANE; } top_s;
  localparam top_s DEFCFG = '{NUM: 2, LANE: '{LEN: 4, WID: 16}};
  localparam top_s ALTCFG = '{NUM: 3, LANE: '{LEN: 5, WID: 24}};
endpackage
module leaf #(parameter cfgp::top_s P = cfgp::DEFCFG) (output logic [7:0] o);
  logic [P.LANE.WID-1:0] w;
  assign w = '0;
  assign o = 8'(P.LANE.LEN);
endmodule
module top (output logic [7:0] o);
  leaf #(.P(cfgp::ALTCFG)) u (.o);
endmodule
