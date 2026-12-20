package p;
  typedef struct packed {
    integer unsigned lanes;
    integer unsigned banks;
  } geo_t;
  localparam geo_t geo0 = '{lanes: 1, banks: 2};
  localparam geo_t geo1 = '{lanes: 3, banks: 4};
  parameter geo_t geo_tbl [2] = '{geo0, geo1};
endpackage
module top
  import p::*;
#(parameter int which_p = 1
  , localparam geo_t sel_lp = geo_tbl[which_p]
  , localparam lanes_lp = sel_lp.lanes
  )
  ();
endmodule
