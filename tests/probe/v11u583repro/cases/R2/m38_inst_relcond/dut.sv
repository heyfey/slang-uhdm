typedef struct packed { int unsigned width; int unsigned depth; } geom_t;
module child #(parameter geom_t BASE = '{width: 12 > 3 ? 12 : 3, depth: 9})(output logic [31:0] o);
  localparam geom_t DER = '{width: BASE.width, depth: 4};
  assign o = DER.depth;
endmodule
module top(output logic [31:0] o, output logic [31:0] p);
  child  u1(.o(o));
  assign p = 0;
endmodule
