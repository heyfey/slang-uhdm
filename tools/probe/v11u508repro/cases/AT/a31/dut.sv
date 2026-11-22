package p;
  typedef struct packed { int lo; int hi; } r_t;
  typedef struct packed { r_t r; int k; } s_t;
  localparam s_t S = '{r: '{lo: 1, hi: 6}, k: 2};
  typedef enum logic [S.r.hi:S.r.lo] { e0, e1 } e_t;
endpackage
module top; endmodule
