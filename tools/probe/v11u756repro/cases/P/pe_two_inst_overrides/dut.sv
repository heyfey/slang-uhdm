package p;
  typedef struct packed {
    integer unsigned lanes;
    integer unsigned banks;
  } geo_t;
  typedef enum {G0, G1, G2} geo_e;
  localparam geo_t geo0 = '{lanes: 1, banks: 2};
  localparam geo_t geo1 = '{lanes: 3, banks: 4};
  localparam geo_t geo2 = '{lanes: 5, banks: 6};
  parameter geo_t [2:0] geo_tbl = {geo2, geo1, geo0};
endpackage
module leaf
  import p::*;
#(parameter geo_e which_p = G0
  , localparam geo_t sel_lp = geo_tbl[which_p]
  , localparam lanes_lp = sel_lp.lanes
  )
  (output logic [31:0] y);
  assign y = lanes_lp;
endmodule
module top (output logic [31:0] y0, output logic [31:0] y1);
  leaf #(.which_p(p::G1)) u0 (.y(y0));
  leaf #(.which_p(p::G2)) u1 (.y(y1));
endmodule
