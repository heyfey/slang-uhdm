package pk;
  typedef struct packed { logic [11:0] Z; logic [3:0] Y; } c_t;
  typedef struct packed { c_t C; logic [3:0] X; } b_t;
  typedef struct packed { b_t B; logic [7:0] T; } a_t;
endpackage
module dut import pk::*; #(parameter a_t P = '{B: '{C: '{Z: 12'hABC, Y: 4'h1}, X: 4'h2}, T: 8'h3}) (output logic [3:0] o);
  assign o = P.B.C.Z[7:4];
endmodule
