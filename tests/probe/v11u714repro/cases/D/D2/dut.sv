package cfg_pkg;
  parameter int unsigned NrMaxRules = 16;
  typedef struct packed {
    int unsigned                 XLEN;
    int unsigned                 NrRules;
    logic [NrMaxRules-1:0][63:0] Length;
  } user_cfg_t;
  typedef struct packed {
    int unsigned XLEN;
    logic        Flag;
  } cfg_t;
  function automatic cfg_t build_config(user_cfg_t c);
    cfg_t r;
    r.XLEN = c.XLEN;
    r.Flag = (c.Length > 0);
    return r;
  endfunction
  localparam user_cfg_t Base = '{
      XLEN: unsigned'(64),
      NrRules: unsigned'(2),
      Length: 1024'({64'b0, 64'b0})};
endpackage
module leaf #(
    parameter cfg_pkg::cfg_t Cfg = cfg_pkg::build_config(cfg_pkg::Base)
) (
    output logic [Cfg.XLEN-1:0] d_o
);
  assign d_o = '0;
endmodule
module mida #(
    parameter cfg_pkg::cfg_t Cfg = cfg_pkg::build_config(cfg_pkg::Base)
) (
    output logic [Cfg.XLEN-1:0] d_o
);
  leaf l (.d_o(d_o));
endmodule
module midb #(
    parameter cfg_pkg::cfg_t Cfg = cfg_pkg::build_config(cfg_pkg::Base)
) (
    output logic [Cfg.XLEN-2:0] d_o
);
  assign d_o = '0;
endmodule
module top (output logic [63:0] x, output logic [62:0] y);
  mida a (.d_o(x));
  midb b (.d_o(y));
endmodule
