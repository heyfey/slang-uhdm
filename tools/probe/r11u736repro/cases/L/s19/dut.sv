package q2;
  parameter int BW = 1;
  parameter int PW = 3;
  typedef enum logic [0:0] { E_A = 1'b0, E_B = 1'b1 } e_t;
  parameter bit [BW-1:0] B = 0;
  parameter bit [PW-1:0] P = 1;
  parameter int I = 1;
  parameter U = 1;
  parameter logic [0:0] L = 1'b0;
  typedef struct packed { logic [1:0] sel; logic [BW+PW-1:0] addr; } impl_t;
  parameter impl_t IMPL = '{ sel: 2'd0, addr: {1'b0, 3'h2} };
endpackage
module top import q2::*; (output logic o);
  assign o = IMPL[0];
endmodule
