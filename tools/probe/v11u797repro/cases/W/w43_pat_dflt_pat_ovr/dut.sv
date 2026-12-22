// v11u797: Cfg's default and the override (w43 pat/pat, w40 pat/call, w39 call/pat, w44 call/call)
package cfg_pkg;
  typedef struct packed { int unsigned XLEN; int unsigned VLEN; } cfg_t;
  function automatic cfg_t mk(int unsigned x);
    cfg_t r;
    r.XLEN = x;
    r.VLEN = x;
    return r;
  endfunction
endpackage
module child #(parameter cfg_pkg::cfg_t Cfg = '{XLEN: 8, VLEN: 8}) (output logic [7:0] b_o);
  typedef struct packed { logic [7:0] x; logic [7:0] y; } it_t;
  localparam it_t I = '{x: Cfg.XLEN'(1), y: Cfg.XLEN'(2)};
  assign b_o = I.y;
endmodule
module dut (output logic [7:0] a);
  child #(.Cfg('{XLEN: 8, VLEN: 8})) u0 (.b_o(a));
endmodule
