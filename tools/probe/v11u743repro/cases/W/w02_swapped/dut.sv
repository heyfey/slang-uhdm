package types_pkg;
  typedef struct packed { int unsigned xlen; bit fpu; } user_t;
  typedef struct packed { int unsigned a; int unsigned b; int unsigned c; } full_t;
  localparam int unsigned Wide = 64;
endpackage
package user_pkg;
  localparam types_pkg::user_t U = '{xlen: 64, fpu: 1'b1};
  localparam types_pkg::user_t U32 = '{xlen: 32, fpu: 1'b0};
endpackage
package make_pkg;
  function automatic types_pkg::full_t make(types_pkg::user_t u);
    types_pkg::full_t r;
    r.a = 5;
    r.b = (u.xlen == 64) ? 32'h10 : 32'h20;
    r.c = 7;
    return r;
  endfunction
endpackage
module dut (output logic [31:0] o, output logic [31:0] o2);
  parameter types_pkg::full_t Cfg32 = make_pkg::make(user_pkg::U32);
  parameter types_pkg::full_t Cfg = make_pkg::make(user_pkg::U);
  assign o = Cfg.b;
  assign o2 = Cfg32.b;
endmodule
