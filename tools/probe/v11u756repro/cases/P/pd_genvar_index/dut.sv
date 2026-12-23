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
#(parameter int idx_p = 0
  , localparam geo_t sel_lp = geo_tbl[idx_p]
  , localparam banks_lp = sel_lp.banks
  )
  (output logic [31:0] y);
  assign y = banks_lp;
endmodule
module top (output logic [31:0] y [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    leaf #(.idx_p(i)) u (.y(y[i]));
  end
endmodule
