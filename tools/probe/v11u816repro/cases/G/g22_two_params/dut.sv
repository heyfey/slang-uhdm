package p;
  typedef struct packed { logic [1:0] a; logic t; } st_t;
  localparam st_t D = '{a: 2'b10, t: 1'b1};
  localparam st_t F = '{a: 2'b01, t: 1'b0};
endpackage
module top(output logic [5:0] o);
  import p::*;
  st_t v [2], w [2];
  initial begin v = '{default: D}; w = '{default: F}; end
endmodule
