package p;
  typedef struct packed { logic [1:0] a; logic t; } st_t;
  localparam st_t D = '{a: 2'b10, t: 1'b1};
endpackage
module top(output logic [5:0] o);
  import p::*;
  st_t v [2];
  st_t w [2];
  initial v = '{default: D};
  initial w = '{default: D};
endmodule
