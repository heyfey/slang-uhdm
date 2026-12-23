interface ifc #(parameter S = 2);
  typedef enum {A, B = S} e_t;
  e_t e;
endinterface
module top #(parameter int unsigned S = 3, parameter integer T = 4)(output logic [31:0] o);
  typedef enum {A = S, B = T + 2} e_t;
  e_t e;
  ifc u ();
  assign o = e;
endmodule
