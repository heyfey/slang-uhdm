package cfg_pkg;
  typedef enum bit [2:0] {M0, M1, M2} mode_t;
endpackage
module top;
  import cfg_pkg::*;
  mode_t modes[2] = '{M2, M1};
endmodule
