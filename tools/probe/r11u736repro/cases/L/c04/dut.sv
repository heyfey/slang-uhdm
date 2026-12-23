package q1;
  parameter bit [1:0] S = 2;
endpackage
package q2;
  parameter int BW = 1;
  parameter int PW = 3;
  typedef enum logic [0:0] { E_A = 1'b0, E_B = 1'b1 } e_t;
  parameter bit [BW-1:0] B = 0;
  parameter bit [PW-1:0] P = 1;
  parameter bit [1:0] S = 2;
  parameter int I = 1;
  parameter U = 1;
  parameter logic [0:0] L = 1'b0;
  typedef struct packed { logic [1:0] sel; logic [3:0] addr; } impl_t;
  parameter impl_t IMPL [2] = '{ '{ sel: q1::S, addr: 4'd1 }, '{ sel: 2'd1, addr: 4'd2 } };
endpackage
module top(output logic o);
  assign o = 1'b0;
endmodule
