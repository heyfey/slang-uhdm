interface typ #(parameter int W = 4) ();
  typedef struct packed { logic [1:0] k; logic [W-1:0] d; } hdr_t;
endinterface
module des (typ types, input logic [5:0] d, output logic o);
  typedef struct packed { logic [1:0] k; logic [3:0] d; } hdr_t;
  hdr_t h;
  assign h = hdr_t'(d);
  assign o = h.k[0];
endmodule
module top (input logic [5:0] d, output logic [1:0] o);
  typ #(4) t0();
  typ #(4) t1();
  des u0 (.types(t0), .d(d), .o(o[0]));
  des u1 (.types(t1), .d(d), .o(o[1]));
endmodule
