module top #(parameter P = 1) (output logic [3:0] w);
  typedef enum logic { A, B } e_t;
  assign w[P] = B;
endmodule
