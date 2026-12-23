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
module other #(
    parameter cfg_pkg::cfg_t Cfg = cfg_pkg::build_config(cfg_pkg::Base)
) (
    output logic [7:0] d_o
);
  logic [7:0] w;
  assign w = '0;
  assign d_o = w[7:0];
endmodule
module top #(
    parameter cfg_pkg::cfg_t Cfg = cfg_pkg::build_config(cfg_pkg::Base)
) (
    output logic [7:0] b_o, c_o
);
  logic [Cfg.XLEN-1:0] w;
  assign w = '0;
  assign b_o = w[7:0];
  if (0) begin : g
    other o (.d_o(c_o));
  end
  else begin : h
    assign c_o = '0;
  end
endmodule
