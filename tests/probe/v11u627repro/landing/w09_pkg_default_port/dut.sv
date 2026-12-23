package p;
  typedef struct packed { logic [3:0] op; logic [7:0] a; } d_t;
endpackage
module top #(parameter type T = p::d_t) (input T [3:0] i, output logic o);
  T [1:0] x;
  assign x = '0;
  assign o = i[0].op[0];
endmodule
