package q2;
  parameter int BW = 2;
  typedef logic [BW-1:0] t_t;
  typedef enum logic [1:0] {E_A, E_B} e_t;
  parameter bit [1:0] V1 = 1;
  parameter bit [BW-1:0] V2 = 2;
  parameter t_t T = 1;
  parameter e_t E = E_B;
  parameter int I = 1;
  parameter U = 1;
  typedef struct packed { logic [1:0] a; logic [1:0] b; } s_t;
endpackage
module mm import q2::*; (output logic o);
  localparam s_t R = '{ a: V1, b: 2'd0 };
  assign o = R[0];
endmodule
module top(output logic o);
  mm u(.o(o));
endmodule
