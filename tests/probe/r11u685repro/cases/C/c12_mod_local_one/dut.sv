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
  des u0 (.types(t0), .d(d), .o(o[0]));
  assign o[1] = 1'b0;
endmodule
