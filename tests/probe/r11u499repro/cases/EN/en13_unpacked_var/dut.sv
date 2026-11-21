module top (output logic [63:0] o);
  typedef enum { A, B } e_t;
  e_t v [3];
  assign o = $bits(v);
endmodule
