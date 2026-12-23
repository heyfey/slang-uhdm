module des #(parameter int W = 4) (input logic [5:0] d, output logic o);
  typedef struct packed { logic [1:0] k; logic [W-1:0] d; } hdr_t;
  hdr_t h;
  assign h = hdr_t'(d);
  assign o = h.k[0];
endmodule
module top (input logic [5:0] d, output logic [1:0] o);
  des #(4) u0 (.d(d), .o(o[0]));
  des #(6) u1 (.d(d), .o(o[1]));
endmodule
