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
    if (u.xlen == 32) r.a = 5; else r.a = 6;
    case (u.sel)
      2'd0: r.b = 10;
      2'd2: r.b = 12;
      default: r.b = 13;
    endcase
    r.c = 1;
    if (u.sel == 2'd2) r.c = (u.xlen == 32) ? 21 : 22;
    return r;
  endfunction
endpackage
module dut (output logic [31:0] o);
  parameter types_pkg::full_t Cfg = make_pkg::make(user_pkg::U);
  assign o = Cfg.a + Cfg.b + Cfg.c;
endmodule
