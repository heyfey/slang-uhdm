module top #(parameter S = 2)(output logic [31:0] o);
  typedef enum {A, B, C = S, D} e_t;
  e_t e;
  assign o = e;
endmodule
