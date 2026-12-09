package p;
typedef enum logic [3:0] {E0, E1} t;
endpackage
module top(output logic [15:0] o);
  typedef struct packed { p::t [3:0] m; } s_t;
  s_t s;
  assign o = s;
endmodule
