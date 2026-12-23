package types_pkg;
  typedef struct packed { int unsigned xlen; logic [1:0] sel; } user_t;
  typedef struct packed { int unsigned a; int unsigned b; int unsigned c; } full_t;
endpackage
package user_pkg;
  localparam types_pkg::user_t U = '{xlen: 32, sel: 2'd2};
endpackage
package make_pkg;
  function automatic types_pkg::full_t make(types_pkg::user_t u);
    types_pkg::full_t r;
    int unsigned t;
    r.a = 5;
    r.b = 12;
    r.c = (u.xlen == 32) ? 21 : 22;
    case (u.sel)
      2'd2: t = 1;
      default: t = 2;
    endcase
    return r;
  endfunction
endpackage
module dut (output logic [31:0] o);
  parameter types_pkg::full_t Cfg = make_pkg::make(user_pkg::U);
  assign o = Cfg.a + Cfg.b + Cfg.c + Cfg.c;
endmodule
