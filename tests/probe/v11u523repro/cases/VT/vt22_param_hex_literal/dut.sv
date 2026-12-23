package p;
  typedef struct packed { logic [7:0] lo; logic [7:0] hi; } w_t;
  localparam w_t W = '{lo: 8'hA5, hi: 8'h3C};
endpackage
module top(output logic [31:0] o);
  p::w_t v [2];
  always_comb v = '{default: p::W};
  assign o = {v[1], v[0]};
endmodule
