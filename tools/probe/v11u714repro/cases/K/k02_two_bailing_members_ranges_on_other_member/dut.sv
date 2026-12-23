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
module top #(
    parameter cfg_pkg::cfg_t Cfg = cfg_pkg::build_config(cfg_pkg::Base)
) (
    input  logic              a_i,
    output logic [Cfg.AW-1:0] b_o,
    output logic              f_o,
    output logic              w_o
);
  logic [Cfg.AW-1:0] first;
  logic [7:0] plain;
  logic [Cfg.AW+1:2] second;
  logic [Cfg.XLEN-1:0] other [2];
  assign first = '0;
  assign plain = 8'd1;
  assign second = {Cfg.AW{a_i}};
  assign other[0] = '0;
  assign other[1] = '1;
  assign b_o = first ^ second ^ other[1][Cfg.AW-1:0];
  assign f_o = Cfg.Flag;
  assign w_o = Cfg.Wide;
endmodule
