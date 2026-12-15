package p;
  parameter bit [1:0] S = 1;
  typedef struct packed { logic [1:0] s; logic [1:0] a; } t_t;
  parameter t_t A [2] = '{ '{s: S, a: 2'd2}, '{s: 2'd2, a: 2'd1} };
endpackage
module dut import p::*; (input logic i, output logic [3:0] a [2]);
  assign a[1] = A[i];
endmodule
