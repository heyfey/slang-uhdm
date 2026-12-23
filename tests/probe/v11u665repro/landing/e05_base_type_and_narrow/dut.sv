module top #(parameter S = 2)(output logic [31:0] o);
  typedef enum logic [1:0] {A = S, B = S + 1} e_t;
  e_t e;
  assign o = e;
endmodule
