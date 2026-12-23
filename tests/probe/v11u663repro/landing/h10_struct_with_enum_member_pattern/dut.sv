package pe;
  typedef enum logic [1:0] {E0, E1, E2} e_t;
  typedef struct packed { e_t e; logic [5:0] v; } s_t;
  parameter s_t SE = '{e: E2, v: 6'h15};
endpackage
module ch #(parameter bit [7:0] RV = '0)(output logic [7:0] q);
  assign q = RV;
endmodule
module top(output logic [7:0] o [1]);
  ch #(.RV(pe::SE)) c0 (.q(o[0]));
endmodule
