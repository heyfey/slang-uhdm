package p;
  typedef enum { A, B, C } e_t;
  typedef struct packed { e_t k; logic [7:0] d; } s_t;
  parameter int N = $bits(s_t);
  parameter int M = (N + 7) / 8;
endpackage
module top (output logic [63:0] o);
  assign o = p::M;
endmodule
