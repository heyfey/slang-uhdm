package types_pkg;
  typedef enum logic [1:0] { Off, Slow, Fast } speed_e;
  typedef struct packed { logic [3:0] lo; logic [3:0] hi; } pair_t;
  typedef struct packed { int unsigned xlen; speed_e sp; } user_t;
  typedef struct packed { speed_e sp; pair_t pr; longint unsigned big; byte sb; logic [63:0] v; } full_t;
endpackage
package user_pkg;
  localparam types_pkg::user_t U = '{xlen: 64, sp: types_pkg::Fast};
endpackage
package make_pkg;
  function automatic types_pkg::full_t make(types_pkg::user_t u);
    types_pkg::full_t r;
    r.sp = (u.xlen == 64) ? u.sp : types_pkg::Off;
    r.pr.lo = (u.xlen == 64) ? 4'd9 : 4'd1;
    r.pr.hi = 4'd2;
    r.big = (u.sp == types_pkg::Fast) ? 64'h1_0000_0000 : 64'd1;
    r.sb = (u.xlen == 32) ? 8'sd5 : -8'sd5;
    r.v = (u.xlen == 64) ? 64'(u.xlen) : 64'd0;
    return r;
  endfunction
endpackage
module dut (output logic [63:0] o);
  parameter types_pkg::full_t Cfg = make_pkg::make(user_pkg::U);
  assign o = Cfg.big;
endmodule
