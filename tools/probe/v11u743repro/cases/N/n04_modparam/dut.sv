package config_pkg;
  typedef struct packed {
    bit                          RVC;
    int unsigned                 W;
    logic [15:0][63:0]           PMPCfgRstVal;
  } cva6_user_cfg_t;
  typedef struct packed {
    int unsigned FETCH_WIDTH;
    bit X;
    logic [15:0][63:0]           PMPCfgRstVal;
  } cva6_cfg_t;
  typedef enum logic [1:0] { E0, E1, E2 } e_t;
endpackage
package cva6_config_pkg;
  localparam CVA6ConfigCExtEn = 1;
  localparam CVA6ConfigW = 32;
  localparam config_pkg::cva6_user_cfg_t cva6_cfg = '{
      RVC: bit'(CVA6ConfigCExtEn),
      W: unsigned'(CVA6ConfigW),
      PMPCfgRstVal: {16{64'h0}}
  };
endpackage
package build_config_pkg;
  function automatic config_pkg::cva6_cfg_t build_config_func(config_pkg::cva6_user_cfg_t CVA6Cfg);
    config_pkg::cva6_cfg_t cfg;
    cfg.PMPCfgRstVal = CVA6Cfg.PMPCfgRstVal;
    cfg.FETCH_WIDTH = 32;
    cfg.X = CVA6Cfg.RVC;
    return cfg;
  endfunction
endpackage
module top();
  localparam CVA6ConfigCExtEn = 1;
  localparam CVA6ConfigW = 32;
  localparam config_pkg::cva6_user_cfg_t cva6_cfg = '{
      RVC: bit'(CVA6ConfigCExtEn),
      W: unsigned'(CVA6ConfigW),
      PMPCfgRstVal: {16{64'h0}}
  };
  parameter config_pkg::cva6_cfg_t CVA6Cfg = build_config_pkg::build_config_func(cva6_cfg);
endmodule
