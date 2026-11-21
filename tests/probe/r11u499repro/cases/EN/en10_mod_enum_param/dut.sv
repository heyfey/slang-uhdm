module top (output logic [31:0] o);
  typedef enum { A, B, C, D } e_t;
  parameter e_t P = D;
  assign o = P;
endmodule
