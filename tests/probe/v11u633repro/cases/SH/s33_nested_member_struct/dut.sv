module child(types t, input logic [8:0] v, output logic [3:0] o);
  typedef t.hdr_t hdr_t;
  hdr_t h;
  assign h = v;
  assign o = h.dest.x;
endmodule
module top(input logic [8:0] v, output logic [3:0] o);
  types t();
  child c(.t(t), .v(v), .o(o));
endmodule
interface types;
  typedef struct packed { logic [3:0] x; logic [3:0] y; } id_t;
  typedef struct packed { logic inv; id_t dest; } hdr_t;
endinterface
