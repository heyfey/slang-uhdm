package p;
  typedef struct packed { logic [1:0] sel; logic [3:0] addr; } t;
  parameter bit [0:0] A = 0;
  parameter bit [2:0] B = 1;
  parameter t X [2] = '{ '{sel: 2'd1, addr: {A, B}}, '{sel: 2'd2, addr: {A, B}} };
endpackage
module dut import p::*; (output logic o);
  assign o = (X[0] == X[1]);
endmodule
