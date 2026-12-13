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
module child
  import cfgp::*;
#(
    parameter cfg_t CFG = cfgp::CFG
) (
    input  logic       clk,
    input  logic       in,
    output logic [3:0] idx_q,
    output logic       flush_q
);
  always_ff @(posedge clk) begin
    if (in || (CFG.u.eccEn && !in)) idx_q <= idx_q + 4'd1;
    if (CFG.u.eccEn) flush_q <= in;
  end
endmodule
module mid
  import cfgp::*;
#(
    parameter cfg_t CFG = cfgp::CFG2
) (
    input  logic       clk,
    input  logic       in,
    output logic [3:0] idx_q,
    output logic       flush_q
);
  child #(.CFG(CFG)) c (.clk(clk), .in(in), .idx_q(idx_q), .flush_q(flush_q));
endmodule
module dut (input logic clk, input logic in, output logic [3:0] i0, i1, i2, i3, output logic [3:0] f);
  child #(.CFG(cfgp::CFG))  c0 (.clk(clk), .in(in), .idx_q(i0), .flush_q(f[0]));
  child #(.CFG(cfgp::CFG2)) c1 (.clk(clk), .in(in), .idx_q(i1), .flush_q(f[1]));
  mid                       m2 (.clk(clk), .in(in), .idx_q(i2), .flush_q(f[2]));
  mid #(.CFG(cfgp::CFG))    m3 (.clk(clk), .in(in), .idx_q(i3), .flush_q(f[3]));
endmodule
