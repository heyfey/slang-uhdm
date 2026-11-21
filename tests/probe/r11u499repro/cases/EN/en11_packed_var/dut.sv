module top (output logic [63:0] o);
  typedef enum { A, B } e_t;
  e_t [3:0] v;
  assign o = $bits(v);
endmodule
