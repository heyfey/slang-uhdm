// v11u797: control of w34: Cfg given by a function call, the cast width a localparam read from it
package cfg_pkg;
  typedef struct packed { int unsigned XLEN; int unsigned VLEN; } cfg_t;
  function automatic cfg_t mk(int unsigned x);
    cfg_t r;
    r.XLEN = x;
    r.VLEN = x;
    return r;
  endfunction
endpackage
module dut #(parameter cfg_pkg::cfg_t Cfg = cfg_pkg::mk(8)) (output logic [7:0] b_o);
  localparam int unsigned W = Cfg.XLEN;
  typedef struct packed { logic [7:0] x; logic [7:0] y; } it_t;
  localparam it_t I = '{x: W'(1), y: W'(2)};
  assign b_o = I.y;
endmodule
