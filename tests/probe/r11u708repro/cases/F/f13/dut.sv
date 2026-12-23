package cfgp;
  typedef struct packed {
    logic [7:0] ways;
    logic       eccEn;
  } user_cfg_t;
  typedef struct packed {
    user_cfg_t   u;
    logic [7:0] aw;
  } cfg_t;
  function automatic user_cfg_t setUserCfg();
    user_cfg_t c;
    c.ways  = 8'd4;
    c.eccEn = 1'b0;
    return c;
  endfunction
  function automatic cfg_t buildCfg(input user_cfg_t u);
    cfg_t c;
    c.u  = u;
    c.aw = 8'd128;
    return c;
  endfunction
  localparam user_cfg_t UserCfg = setUserCfg();
  localparam cfg_t      CFG     = buildCfg(UserCfg);
endpackage

module child import cfgp::*; #(parameter cfg_t CFG = cfgp::CFG) (output logic o);
endmodule

module top import cfgp::*; #(parameter cfg_t CFG = cfgp::CFG) (output logic o);
  child #(.CFG(CFG)) u (.o(o));
endmodule
