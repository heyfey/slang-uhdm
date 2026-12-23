package p;
  typedef struct packed { int unsigned xlen; bit fpu; } user_t;
  typedef struct packed { int unsigned a; int unsigned b; bit c; } full_t;
  localparam user_t U = '{xlen: 64, fpu: bit'(1)};
  function automatic full_t make(user_t u);
    int unsigned l = 3;
    full_t r;
    r.a = (u.xlen == 64) ? 8 : 4;
    r.b = l;
    r.c = u.fpu;
    return r;
  endfunction
  localparam full_t InPkg = make(U);
endpackage
module dut import p::*; (output logic [31:0] o, output logic [31:0] q);
  localparam full_t ByImport = make(U);
  localparam user_t Mine = '{xlen: 32, fpu: bit'(0)};
  localparam full_t ByModPat = make(Mine);
  assign o = ByImport.a + InPkg.b;
  assign q = ByModPat.a;
endmodule
