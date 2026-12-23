package p;
typedef logic [3:0] t;
endpackage
module top(output logic [15:0] o);
  localparam int D = 4;
  typedef struct packed { p::t [D-1:0] m; } s_t;
  s_t s;
  assign o = s;
endmodule
