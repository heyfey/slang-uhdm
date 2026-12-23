package cfg_pkg;
  typedef enum int unsigned {M0 = 10, M1 = 20} mode_t;
endpackage
module top;
  cfg_pkg::mode_t modes[2] = '{cfg_pkg::M1, cfg_pkg::M0};
endmodule
