module top (output logic [63:0] o);
  typedef enum { A, B, C } e_t;
  e_t v;
  assign o = $bits(v);
endmodule
