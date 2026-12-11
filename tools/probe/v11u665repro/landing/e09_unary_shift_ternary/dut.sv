module top #(parameter S = 2)(output logic [31:0] o);
  typedef enum {A = -S + 8, B = S << 2, C = S ? 20 : 30, D = S % 2 + 40} e_t;
  e_t e;
  assign o = e;
endmodule
