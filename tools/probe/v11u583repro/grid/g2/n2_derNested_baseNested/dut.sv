package cfgpkg;
  typedef struct packed { int unsigned x; int unsigned y; } pt_t;
  typedef struct packed { pt_t corner; int unsigned depth; } geom_t;
  typedef struct packed { int unsigned y; int unsigned depth; } flat2_t;
  localparam geom_t BASE = '{corner: '{x: 3, y: 5}, depth: 9};
  localparam geom_t DER = '{corner: '{x: BASE.depth, y: 1}, depth: 4};
endpackage
module top(output logic [31:0] o);
  assign o = cfgpkg::DER.depth;
endmodule
