typedef struct packed { int unsigned x; int unsigned y; } pt_t;
typedef struct packed { pt_t corner; int unsigned depth; } geom_t;
typedef struct packed { int unsigned p; int unsigned q; } flat_t;
module child #(parameter geom_t BASE = '{corner: '{x: 3, y: 5}, depth: 9})(output logic [31:0] o);
  localparam flat_t DER = '{p: BASE.depth, q: 1};
  assign o = DER.q;
endmodule
module top(output logic [31:0] o, output logic [31:0] p);
  child  u1(.o(o));
  assign p = 0;
endmodule
