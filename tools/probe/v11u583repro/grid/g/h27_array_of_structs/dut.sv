package cfgpkg;
  typedef struct packed { int unsigned width; int unsigned depth; } geom_t;
  localparam geom_t BASE = '{width: 12, depth: 9};
  localparam geom_t TBL [2] = '{'{width: BASE.width, depth: 4}, '{width: 1, depth: 2}};
endpackage
module top(output logic [31:0] o);
  assign o = cfgpkg::TBL[0].depth;
endmodule
