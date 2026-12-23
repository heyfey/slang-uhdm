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
module top
  import p::*;
#(parameter geo_e which_p = G1
  , localparam geo_t sel_lp = geo_tbl[which_p]
  , localparam total_lp = sel_lp.lanes + sel_lp.banks
  )
  ();
endmodule
