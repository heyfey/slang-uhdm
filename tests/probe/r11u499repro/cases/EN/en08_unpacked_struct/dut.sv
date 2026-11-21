module top (output logic [63:0] o);
  typedef enum { A, B } e_t;
  typedef struct { e_t k; logic [3:0] d; } s_t;
  s_t arr [2];
  assign o = $bits(arr);
endmodule
