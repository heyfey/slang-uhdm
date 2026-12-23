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
    r.a = (u.xlen == 64) ? types_pkg::Wide : types_pkg::Narrow;
    r.b = (u.xlen == 32) ? 32'h10 : 32'h20;
    r.c = u.fpu ? -1 : 1;
    r.d = (u.mode == 4'd8) ? 8'hA5 : 8'h5A;
    r.e = ((u.xlen == 64) ? (u.fpu ? 3 : 2) : 1);
    r.f = (u.xlen == 64) ? u.xlen / 8 : u.xlen / 4;
    r.g = u.fpu ? (r.a + 1) : r.a;
    r.h = (u.mode != 4'd0) ? u.fpu : 1'b0;
    return r;
  endfunction
endpackage
module dut (output logic [31:0] o, output logic [7:0] d);
  localparam types_pkg::full_t Cfg = make_pkg::make(user_pkg::U);
  assign o = Cfg.a + Cfg.e;
  assign d = Cfg.d;
endmodule
