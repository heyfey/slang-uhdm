package p;
  typedef struct packed { int unsigned XLEN; } cfg_t;
  function automatic cfg_t mk(int unsigned x);
    cfg_t r;
    r.XLEN = x;
    return r;
  endfunction
endpackage
module top #(parameter p::cfg_t Cfg = p::mk(16)) (input logic a, output logic [7:0] o);
  localparam type it_t = struct packed { logic [Cfg.XLEN-1:0] S; };
  localparam it_t INT = '{S: (Cfg.XLEN'(1) << (Cfg.XLEN - 1)) | Cfg.XLEN'(1)};
  assign o = 8'd0;
endmodule
module wrap (input logic a, output logic [7:0] o1, o2);
  top u1 (.a(a), .o(o1));
  top #(.Cfg(p::mk(4))) u2 (.a(a), .o(o2));
endmodule
