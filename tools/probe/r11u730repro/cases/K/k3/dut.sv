package p;
  typedef struct packed { logic [1:0] sel; logic [3:0] addr; } t;
  parameter t X [2] = '{ '{sel: 2'd0, addr: {1'b0, 3'd1}}, '{sel: 2'd0, addr: {1'b0, 3'd2}} };
endpackage
module dut import p::*; (output logic o);
  assign o = (X[0] == X[1]);
endmodule
