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
    int unsigned lc;
    types_pkg::full_t r;
    lc = 9;
    r.a = 7;
    r.b = 8;
    r.c = lc;
    r.d = 6'd3;
    r.e = 4;
    r.f = 1'b1;
    r.g = 5;
    return r;
  endfunction
endpackage
module dut (output logic [31:0] o);
  parameter types_pkg::full_t Cfg = make_pkg::make(user_pkg::U);
  assign o = Cfg.a + Cfg.b;
endmodule
