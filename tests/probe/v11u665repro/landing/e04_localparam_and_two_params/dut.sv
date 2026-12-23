module top #(parameter S = 2, parameter T = 3)(output logic [31:0] o);
  localparam L = 1;
  typedef enum {A = L, B = S + T + 1, C = (S + T) * 2} e_t;
  e_t e;
  assign o = e;
endmodule
