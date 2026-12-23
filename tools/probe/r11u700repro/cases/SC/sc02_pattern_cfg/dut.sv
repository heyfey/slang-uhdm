package p;
  typedef struct packed { int unsigned XLEN; } cfg_t;
endpackage
module top #(parameter p::cfg_t Cfg = '{XLEN: 8}) (input logic a, output logic [7:0] o);
  localparam type it_t = struct packed { logic [Cfg.XLEN-1:0] S; };
  localparam it_t INT = '{S: (Cfg.XLEN'(1) << (Cfg.XLEN - 1)) | Cfg.XLEN'(1)};
  assign o = INT.S;
endmodule
