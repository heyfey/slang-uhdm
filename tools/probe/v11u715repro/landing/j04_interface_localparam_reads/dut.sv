package cfgp;
  typedef struct packed {
    logic [31:0] ways;
    logic [31:0] sets;
    logic        eccEn;
    logic        lowLatency;
  } user_cfg_t;
  typedef struct packed {
    user_cfg_t   u;
    logic [31:0] accessWidth;
    logic [31:0] setWidth;
  } cfg_t;
  function automatic user_cfg_t setUserCfg();
    user_cfg_t c;
    c.ways       = 32'd4;
    c.sets       = 32'd64;
    c.eccEn      = 1'b0;
    c.lowLatency = 1'b1;
    return c;
  endfunction
  function automatic user_cfg_t setOtherCfg();
    user_cfg_t c;
    c.ways       = 32'd8;
    c.sets       = 32'd16;
    c.eccEn      = 1'b1;
    c.lowLatency = 1'b0;
    return c;
  endfunction
  function automatic cfg_t buildCfg(input user_cfg_t u);
    cfg_t c;
    c.u           = u;
    c.accessWidth = 32'd128;
    c.setWidth    = 32'd6;
    return c;
  endfunction
  localparam user_cfg_t UserCfg  = setUserCfg();
  localparam cfg_t      CFG      = buildCfg(UserCfg);
  localparam user_cfg_t OtherCfg = setOtherCfg();
  localparam cfg_t      CFG2     = buildCfg(OtherCfg);
endpackage
interface cbus
  import cfgp::*;
#(
    parameter cfg_t CFG = cfgp::CFG
);
  logic [3:0] idx;
  logic       ecc;
  assign ecc = CFG.u.eccEn;
endinterface
module user
  import cfgp::*;
#(
    parameter cfg_t CFG = cfgp::CFG
) (input logic in, output logic [31:0] w, output logic e);
  localparam logic [31:0] Ways = CFG.u.ways;
  localparam cfg_t Copy = CFG;
  assign w = Ways + Copy.setWidth;
  assign e = in & Copy.u.eccEn;
endmodule
module dut (input logic in, output logic [31:0] w0, w1, output logic [1:0] e, output logic [1:0] ecc);
  cbus #(.CFG(cfgp::CFG2)) b0 ();
  cbus b1 ();
  user #(.CFG(cfgp::CFG2)) u0 (.in(in), .w(w0), .e(e[0]));
  user u1 (.in(in), .w(w1), .e(e[1]));
  assign ecc = {b1.ecc, b0.ecc};
endmodule
