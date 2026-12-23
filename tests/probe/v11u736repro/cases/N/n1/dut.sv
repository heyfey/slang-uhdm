package p;
  parameter bit [1:0] S = 1;
  typedef struct packed { logic [1:0] sel; logic [3:0] addr; } t_t;
  parameter t_t A [2] = '{ '{sel: S, addr: 4'd1}, '{sel: S, addr: 4'd2} };
  parameter t_t ISO = '{sel: S, addr: 4'd3};
endpackage
module cfg import p::*; #(parameter int K = 0) (output logic [5:0] q);
  assign q = A[0];
endmodule
module dut(output logic [5:0] q);
  cfg u(.q(q));
endmodule
