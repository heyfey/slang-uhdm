package p;
  typedef enum { A, B, C } e_t;
  typedef struct packed { e_t k; logic [7:0] d; } s_t;
  parameter s_t P = '0;
endpackage
module top (output logic [63:0] o);
  assign o = p::P;
endmodule
