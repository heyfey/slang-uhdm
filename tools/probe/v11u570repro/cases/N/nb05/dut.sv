// overridden inside a generate loop
package cfgp;
  typedef struct packed { int unsigned LEN; int unsigned WID; } lane_s;
  typedef struct packed { int unsigned NUM; lane_s LANE; } top_s;
  localparam top_s DEFCFG = '{NUM: 2, LANE: '{LEN: 4, WID: 16}};
  localparam top_s ALTCFG = '{NUM: 3, LANE: '{LEN: 5, WID: 24}};
endpackage
module leaf #(parameter cfgp::top_s P = cfgp::DEFCFG) (output logic [7:0] o);
  localparam int unsigned BW = P.LANE.WID / 2;
  assign o = 8'(BW);
endmodule
module top (output logic [7:0] o [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    leaf #(.P(cfgp::ALTCFG)) u (.o(o[i]));
  end
endmodule
