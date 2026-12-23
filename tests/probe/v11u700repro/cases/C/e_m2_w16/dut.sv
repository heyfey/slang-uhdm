package p;
  typedef struct packed { int unsigned AW; int unsigned XLEN; } cfg_t;
  function automatic cfg_t mk(int unsigned x);
    cfg_t r;
    r.AW = 5;
    r.XLEN = x;
    return r;
  endfunction
endpackage
module top #(parameter p::cfg_t Cfg = p::mk(16)) (input logic a, output logic [7:0] o);
  localparam type it_t = struct packed { logic [Cfg.XLEN-1:0] S; };
  localparam it_t INT = '{S: (Cfg.XLEN'(1) << (Cfg.XLEN - 1)) | Cfg.XLEN'(1)};
  assign o = 8'd0;
endmodule
