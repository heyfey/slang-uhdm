package types_pkg;
  typedef struct packed { int unsigned xlen; bit fpu; logic [3:0] mode; } user_t;
  typedef struct packed {
    int unsigned a; int unsigned b; int c; logic [7:0] d; int unsigned e; int unsigned f; int unsigned g; bit h;
  } full_t;
  localparam int unsigned Wide = 64;
  localparam int unsigned Narrow = 32;
endpackage
package user_pkg;
  localparam types_pkg::user_t U = '{xlen: 64, fpu: 1'b1, mode: 4'd8};
endpackage
package make_pkg;
  function automatic types_pkg::full_t make(types_pkg::user_t u);
    types_pkg::full_t r;
    r.a = 7;
    r.b = 8;
    r.c = 9;
    r.d = 8'h11;
    r.e = 4;
    r.f = 5;
    r.g = 6;
    r.h = (u.mode != 4'd0) ? u.fpu : 1'b0;
    return r;
  endfunction
endpackage
module dut (output logic [31:0] o, output logic [7:0] d);
  localparam types_pkg::full_t Cfg = make_pkg::make(user_pkg::U);
  assign o = Cfg.a + Cfg.e;
  assign d = Cfg.d;
endmodule
