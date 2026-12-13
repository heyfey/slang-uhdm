package cfgp;
  typedef struct packed { logic [7:0] ways; logic eccEn; } user_cfg_t;
  typedef struct packed { user_cfg_t u; logic [7:0] aw; } cfg_t;
  function automatic user_cfg_t setUserCfg();
    user_cfg_t c;
    c.ways = 8'd4;
    c.eccEn = 1'b0;
    return c;
  endfunction
  function automatic cfg_t buildCfg(input user_cfg_t u);
    cfg_t c;
    c.u = u;
    c.aw = 8'd128;
    return c;
  endfunction
  localparam user_cfg_t UserCfg = setUserCfg();
  localparam cfg_t CFG = buildCfg(UserCfg);
  localparam cfg_t ALT = buildCfg('{ways: 8'd2, eccEn: 1'b1});
endpackage
module child import cfgp::*; #(parameter cfg_t CFG = cfgp::CFG,
                               parameter user_cfg_t UserCfg = cfgp::UserCfg) (
  output logic [7:0] o, output logic e);
  assign o = CFG.aw + CFG.u.ways;
  assign e = UserCfg.eccEn;
endmodule
module top import cfgp::*; (output logic [7:0] o0, o1, o2, output logic e0, e1, e2);
  child u0 (.o(o0), .e(e0));
  child #(.CFG(cfgp::ALT)) u1 (.o(o1), .e(e1));
  for (genvar i = 0; i < 1; i++) begin : g
    child #(.UserCfg('{ways: 8'd9, eccEn: 1'b1})) u2 (.o(o2), .e(e2));
  end
endmodule
