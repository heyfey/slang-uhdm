package cfgpkg;
  typedef struct packed { int unsigned x; int unsigned y; } pt_t;
  typedef struct packed { pt_t corner; int unsigned depth; } geom_t;
  typedef struct packed { int unsigned p; int unsigned q; logic [63:0] pad; } flat_t;
  localparam geom_t BASE = '{corner: '{x: 3, y: 5}, depth: 9};
  localparam flat_t DER = '{p: BASE.depth, q: 1, pad: 0};
endpackage
module top(output logic [31:0] o);
  assign o = cfgpkg::DER.q;
endmodule
