interface typ ();
  typedef enum logic [1:0] {A, B, C} pt_e;
  typedef struct packed { pt_e k; logic [3:0] d; } hdr_fields;
  typedef hdr_fields hdr_t;
endinterface
module des (typ types, input logic [5:0] d, output logic o);
  typedef types.hdr_t hdr_t;
  hdr_t h;
  assign h = hdr_t'(d);
  assign o = h.k == 2'd1;
endmodule
module top (input logic [5:0] d, output logic o);
  typ t0();
  des u0 (.types(t0), .d(d), .o(o));
endmodule
