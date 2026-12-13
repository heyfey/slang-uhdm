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
module unit #(
    parameter cfg_pkg::cfg_t Cfg = cfg_pkg::build_config(cfg_pkg::Base)
) (
    input  logic                a_i,
    output logic [Cfg.XLEN-1:0] b_o,
    output logic                f_o
);
  localparam type it_t = struct packed {
    logic [Cfg.XLEN-1:0] S_SW;
    logic [Cfg.XLEN-1:0] M_SW;
  };
  localparam it_t INT = '{
      S_SW: (Cfg.XLEN'(1) << (Cfg.XLEN - 1)) | Cfg.XLEN'(1),
      M_SW: (Cfg.XLEN'(1) << (Cfg.XLEN - 1)) | Cfg.XLEN'(3)
  };
  assign b_o = a_i ? INT.S_SW : INT.M_SW;
  assign f_o = Cfg.Flag;
endmodule
module top (input logic a, output logic [63:0] x, output logic [31:0] y, output logic [63:0] z, output logic [2:0] f);
  unit u0 (.a_i(a), .b_o(x), .f_o(f[0]));
  unit #(.Cfg(cfg_pkg::build_config(cfg_pkg::Small))) u1 (.a_i(a), .b_o(y), .f_o(f[1]));
  for (genvar g = 0; g < 1; g++) begin : G
    unit u2 (.a_i(~a), .b_o(z), .f_o(f[2]));
  end
endmodule
