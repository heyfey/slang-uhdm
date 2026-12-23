package q2;
  parameter bit [0:0] B = 1;
  parameter bit [1:0] S = 2;
  parameter bit [2:0] P = 5;
  typedef struct packed { logic [1:0] sel; logic [3:0] addr; } impl_t;
  typedef struct packed { impl_t a; logic [3:0] b; } outer_t;
  parameter outer_t NEST [3] = '{ '{ a: '{ sel: S, addr: {B, P} }, b: {P, 1'b0} }, '{ a: '{ sel: 2'd1, addr: 4'd2 }, b: {S, S} }, '{ a: '{ sel: S, addr: {{2{B}}, S} }, b: 4'd0 } };
endpackage
module top(output logic o);
  assign o = q2::NEST[0].b[0];
endmodule
