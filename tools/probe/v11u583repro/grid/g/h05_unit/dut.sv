typedef struct packed { int unsigned width; int unsigned depth; } geom_t;
localparam geom_t BASE = '{width: 12, depth: 9};
localparam geom_t DER = '{width: BASE.width, depth: 4};
module top(output logic [31:0] o);
  assign o = DER.depth;
endmodule
