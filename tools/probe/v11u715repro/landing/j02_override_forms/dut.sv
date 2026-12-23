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
module bare
  import cfgp::*;
#(
    parameter cfg_t C = CFG
) (
    input  logic in,
    output logic o
);
  assign o = in ^ C.u.lowLatency;
endmodule
module dut (input logic clk, input logic in, output logic [3:0] i0, i1, i2, output logic [2:0] f, output logic [2:0] o);
  child #(.CFG(cfgp::buildCfg(cfgp::setOtherCfg()))) c0 (.clk(clk), .in(in), .idx_q(i0), .flush_q(f[0]));
  child #(.CFG('{u: '{ways: 32'd2, sets: 32'd2, eccEn: 1'b1, lowLatency: 1'b0}, accessWidth: 32'd1, setWidth: 32'd1})) c1 (.clk(clk), .in(in), .idx_q(i1), .flush_q(f[1]));
  child #(cfgp::CFG2) c2 (.clk(clk), .in(in), .idx_q(i2), .flush_q(f[2]));
  bare b0 (.in(in), .o(o[0]));
  bare #(.C(cfgp::CFG2)) b1 (.in(in), .o(o[1]));
  bare #(.C(cfgp::CFG)) b2 (.in(in), .o(o[2]));
endmodule
