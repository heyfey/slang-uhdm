package cfg_pkg;
  parameter int unsigned NrMaxRules = 16;
  typedef struct packed {
    int unsigned                 XLEN;
    int unsigned                 NrRules;
    logic [NrMaxRules-1:0][63:0] Length;
  } user_cfg_t;
  typedef struct packed {
    int unsigned XLEN;
    int unsigned AW;
    logic        Flag;
    logic        Wide;
  } cfg_t;
  function automatic cfg_t build_config(user_cfg_t c);
    cfg_t r;
    r.XLEN = c.XLEN;
    r.AW = c.XLEN / 2;
    r.Flag = (c.NrRules > 0) && (c.Length > 0);
    r.Wide = (c.Length[0] != 64'd7);
    return r;
  endfunction
  localparam user_cfg_t Base = '{
      XLEN: unsigned'(64),
      NrRules: unsigned'(2),
      Length: 1024'({64'b0, 64'b0})};
  localparam user_cfg_t Small = '{
      XLEN: unsigned'(32),
      NrRules: unsigned'(0),
      Length: 1024'({64'b0, 64'd5})};
endpackage
module leaf #(
    parameter cfg_pkg::cfg_t Cfg = cfg_pkg::build_config(cfg_pkg::Base)
) (
    input  logic [Cfg.XLEN-1:0] d_i,
    output logic [Cfg.XLEN-1:0] d_o,
    output logic                f_o
);
  logic [Cfg.AW-1:0] half;
  assign half = d_i[Cfg.AW-1:0];
  assign d_o = {half, half};
  assign f_o = Cfg.Flag;
endmodule
module mid #(
    parameter cfg_pkg::cfg_t Cfg = cfg_pkg::build_config(cfg_pkg::Base)
) (
    input  logic [Cfg.XLEN-1:0] d_i,
    output logic [Cfg.XLEN-1:0] d_o,
    output logic                f_o
);
  leaf #(.Cfg(Cfg)) l (.d_i(d_i), .d_o(d_o), .f_o(f_o));
endmodule
module top (input logic [63:0] a, b, output logic [63:0] x, y, z, output logic [2:0] f);
  mid m0 (.d_i(a), .d_o(x), .f_o(f[0]));
  mid m1 (.d_i(b), .d_o(y), .f_o(f[1]));
  leaf l2 (.d_i(a ^ b), .d_o(z), .f_o(f[2]));
endmodule
