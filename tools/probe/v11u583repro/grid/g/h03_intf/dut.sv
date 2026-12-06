typedef struct packed { int unsigned width; int unsigned depth; } geom_t;
interface bus_if;
  localparam geom_t BASE = '{width: 12, depth: 9};
  localparam geom_t DER = '{width: BASE.width, depth: 4};
  logic [31:0] w;
  assign w = DER.depth;
endinterface
module top(output logic [31:0] o);
  bus_if bi();
  assign o = bi.w;
endmodule
