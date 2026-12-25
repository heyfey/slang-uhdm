package m;
  typedef enum logic [3:0] {
    MuBi4True  = 4'h6,
    MuBi4False = 4'h9
  } mubi4_t;
endpackage

package p;
  import m::*;
  typedef struct packed {
    mubi4_t en;
    mubi4_t wr_en;
  } page_cfg_t;
  typedef struct packed {
    logic   [3:0] base;
    page_cfg_t    cfg;
  } region_cfg_t;
  parameter page_cfg_t CfgAllowRd = '{
    en:    MuBi4True,
    wr_en: MuBi4False
  };
  parameter page_cfg_t CfgNoAccess = '{
    en:    MuBi4True,
    wr_en: MuBi4False
  };
  parameter region_cfg_t InfoCfg [2] = '{
    '{
      base: 4'd1,
      cfg:  CfgAllowRd
    },
    '{
      base: 4'd2,
      cfg:  CfgAllowRd
    }
  };
  parameter region_cfg_t InitCfg = '{
    base: 4'd0,
    cfg:  CfgNoAccess
  };
endpackage

module top
  import p::*;
(
  input  logic       s,
  output page_cfg_t  o
);
  always_comb begin
    o = CfgNoAccess;
    if (s) o = InitCfg.cfg;
  end
endmodule
