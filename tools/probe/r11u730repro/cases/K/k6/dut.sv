package p;
  typedef struct packed { logic [1:0] sel; logic [3:0] addr; } t;
  parameter bit [1:0] S = 0;
  parameter t X [2] = '{ '{sel: S, addr: 4'd1}, '{sel: S, addr: 4'd2} };
endpackage
module dut import p::*; (output logic o);
  assign o = (X[0] == X[1]);
endmodule
