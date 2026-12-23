package cfgpkg;
  typedef struct packed { int unsigned x; int unsigned y; } pt_t;
  typedef struct packed { pt_t corner; int unsigned depth; } geom_t;
  typedef struct packed { int unsigned y; int unsigned depth; } flat2_t;
  localparam flat2_t BASE = '{y: 3, depth: 9};
  localparam geom_t DER = '{corner: '{x: 1, y: 2}, depth: BASE.depth};
endpackage
module top(output logic [31:0] o);
  assign o = cfgpkg::DER.depth;
endmodule
