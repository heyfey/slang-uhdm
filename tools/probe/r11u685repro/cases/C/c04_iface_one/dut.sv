interface typ #(parameter int W = 4) ();
  typedef struct packed { logic [1:0] k; logic [W-1:0] d; } hdr_t;
endinterface
interface fif (typ types);
  typedef types.hdr_t hdr_t;
  logic [5:0] d;
  logic o;
  assign o = hdr_t'(d) == 0;
endinterface
module top (input logic [5:0] d, output logic o);
  typ #(4) t0();
  fif f0 (t0);
  assign f0.d = d;
  assign o = f0.o;
endmodule
