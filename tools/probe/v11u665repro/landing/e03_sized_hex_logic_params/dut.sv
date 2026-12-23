module top #(parameter S = 4'd2, parameter T = 'h3, parameter logic [3:0] U = 5)(output logic [31:0] o);
  typedef enum {A = S, B = T + 4, C = U + 6} e_t;
  e_t e;
  assign o = e;
endmodule
