package types_pkg;
  typedef struct packed { int unsigned xlen; bit fpu; } user_t;
  typedef struct packed { int unsigned a; int unsigned b; bit c; } full_t;
endpackage
package user_pkg;
  localparam types_pkg::user_t U32 = '{xlen: 32, fpu: bit'(0)};
  localparam types_pkg::user_t U64 = '{xlen: 64, fpu: bit'(1)};
endpackage
package make_pkg;
  function automatic types_pkg::full_t make(types_pkg::user_t u);
    int unsigned half = (u.xlen == 32) ? 16 : 32;
    types_pkg::full_t r;
    r.a = (u.xlen == 32) ? 4 : 8;
    r.b = half;
    r.c = (u.xlen == 16) ? 1'b0 : u.fpu;
    return r;
  endfunction
endpackage
module leaf #(parameter types_pkg::full_t C = make_pkg::make(user_pkg::U32)) (output logic [31:0] o);
  assign o = C.a + C.b;
endmodule
module dut (output logic [31:0] o0, output logic [31:0] o1, output logic [31:0] o2);
  parameter types_pkg::full_t C64 = make_pkg::make(user_pkg::U64);
  leaf u0 (.o(o0));
  leaf #(.C(C64)) u1 (.o(o1));
  leaf #(.C(make_pkg::make(user_pkg::U64))) u2 (.o(o2));
endmodule
