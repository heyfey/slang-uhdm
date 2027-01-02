module top();
  localparam max_cfgs = 1;
  localparam lg_max_cfgs = ((max_cfgs) == 1) ? 1 : $clog2((max_cfgs));
  logic [lg_max_cfgs:0] a;
endmodule
