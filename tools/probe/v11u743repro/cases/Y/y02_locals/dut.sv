package types_pkg;
  typedef logic [5:0] idx_t;
  typedef struct packed { int unsigned xlen; bit fpu; } user_t;
  typedef struct packed { int unsigned a; int unsigned b; int unsigned c; idx_t d; int unsigned e; bit f; int g; } full_t;
  localparam int unsigned Base = 12;
endpackage
package user_pkg;
  localparam types_pkg::user_t U = '{xlen: 64, fpu: 1'b0};
endpackage
package make_pkg;
  function automatic types_pkg::full_t make(types_pkg::user_t u);
    int unsigned la = 7;
    int unsigned lb = types_pkg::Base;
    int unsigned lc;
    types_pkg::idx_t ld = 6'd33;
    bit lf = (u.xlen == 64);
    int lg = -3;
    types_pkg::full_t r;
    lc = 9;
    r.a = la;
    r.b = lb;
    r.c = lc;
    r.d = ld;
    r.e = la;
    r.f = lf;
    r.g = lg;
    return r;
  endfunction
endpackage
module dut (output logic [31:0] o);
  parameter types_pkg::full_t Cfg = make_pkg::make(user_pkg::U);
  assign o = Cfg.a + Cfg.b;
endmodule
