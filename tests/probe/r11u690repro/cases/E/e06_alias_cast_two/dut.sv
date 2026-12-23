interface typ #(parameter int W = 4) ();
  typedef enum logic [1:0] {A, B, C} pt_e;
  typedef struct packed { pt_e k; logic [W-1:0] d; } hdr_fields;
  typedef hdr_fields hdr_t;
endinterface
module des (typ types, input logic [5:0] d, output logic o);
  typedef types.hdr_t hdr_t;
  hdr_t h;
  assign h = hdr_t'(d);
  assign o = h.k == 2'd1;
endmodule
module top (input logic [5:0] d, output logic [1:0] o);
  typ #(4) t0();
  typ #(4) t1();
  des u0 (.types(t0), .d(d), .o(o[0]));
  des u1 (.types(t1), .d(d), .o(o[1]));
endmodule
