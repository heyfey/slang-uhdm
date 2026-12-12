package p;
  typedef struct packed { int unsigned XLEN; } cfg_t;
  function automatic cfg_t mk(int unsigned x);
    cfg_t r;
    r.XLEN = x;
    return r;
  endfunction
endpackage
module leaf #(parameter p::cfg_t Cfg = p::mk(8)) (input logic a, output logic [7:0] o);
  localparam type it_t = struct packed { logic [Cfg.XLEN-1:0] S; };
  localparam it_t INT = '{S: (Cfg.XLEN'(1) << (Cfg.XLEN - 1)) | Cfg.XLEN'(1)};
  assign o = 8'd0;
endmodule
module top (input logic a, output logic [7:0] o0, output logic [7:0] o1);
  leaf u0 (.a(a), .o(o0));
  leaf #(.Cfg(p::mk(16))) u1 (.a(a), .o(o1));
endmodule
