package p;
typedef enum logic [3:0] {E0, E1} t;
typedef struct packed { t a; logic b; } s_t;
endpackage
module top(output logic [4:0] o);
  p::s_t s;
  assign o = s;
endmodule
