package cfgp;
  typedef struct packed { int unsigned WID; int unsigned LEN; } lane_s;
  typedef struct packed { lane_s LANE; int unsigned NUM; } top_s;
  localparam top_s DEFCFG = '{NUM: 2, LANE: '{LEN: 4, WID: 16}};
endpackage
module leaf #(parameter cfgp::top_s P = cfgp::DEFCFG) (output logic [7:0] o);
  localparam int unsigned BW = P.LANE.WID / 2;
  assign o = 8'(BW);
endmodule
module top (output logic [7:0] o);
  leaf #(.P(cfgp::DEFCFG)) u (.o);
endmodule
