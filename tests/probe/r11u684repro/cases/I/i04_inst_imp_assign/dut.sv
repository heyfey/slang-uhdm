package p;
  typedef struct packed { logic [1:0] sel; logic [3:0] addr; } t;
  parameter bit [1:0] S = 0;
  parameter t R = '{sel: S, addr: 4'd3};
endpackage
module cfg import p::*; (output logic [5:0] o);
  assign o = R;
endmodule
module dut(output logic [5:0] o);
  cfg u0 (.o(o));
endmodule
