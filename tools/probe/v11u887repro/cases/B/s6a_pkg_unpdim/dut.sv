package pk;
  localparam max_cfgs = 1;
endpackage
module top();
  import pk::*;
  parameter int all_cfgs_gp [max_cfgs:0] = '{0, 1};
endmodule
