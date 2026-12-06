typedef struct packed { int unsigned width; int unsigned depth; } geom_t;
module top(output logic [31:0] o);
  localparam geom_t BASE = '{width: 12, depth: 9};
  localparam geom_t DER = '{width: BASE.width, depth: 4};
  assign o = DER.depth;
endmodule
