package p;
  typedef struct packed { logic [1:0] sel; logic [3:0] addr; } t;
  parameter bit [1:0] S = 0;
  parameter bit [0:0] A = 0;
  parameter bit [2:0] B = 1;
  parameter t X [2] = '{ '{sel: S, addr: {A, B}}, '{sel: S, addr: {A, B}} };
endpackage
module dut import p::*; (output logic o);
  assign o = (X[0] == X[1]);
endmodule
