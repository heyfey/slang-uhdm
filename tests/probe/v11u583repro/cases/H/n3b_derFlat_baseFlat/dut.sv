package cfgpkg;
  typedef struct packed { int unsigned x; int unsigned y; } pt_t;
  typedef struct packed { int unsigned y; int unsigned depth; } flat2_t;
  typedef struct packed { int unsigned p; int unsigned q; } flat_t;
  localparam flat2_t BASE = '{y: 3, depth: 9};
  localparam flat_t DER = '{p: BASE.depth, q: 1};
endpackage
module top(output logic [31:0] o);
  assign o = cfgpkg::DER.q;
endmodule
