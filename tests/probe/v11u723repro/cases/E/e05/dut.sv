package p;
  typedef struct packed { logic a; logic [2:0] off; } info_t;
  typedef union packed { logic [3:0] w; logic [1:0][1:0] h; } un_t;
endpackage
module dut import p::*; #(parameter info_t [1:0] P = '{'{a: 1'b1, off: 3'd3}, '{a: 1'b0, off: 3'd2}}) (input logic s, output logic [3:0] o);
  assign o = P[s];
endmodule
module top (input logic s, output logic [3:0] o0, o1, o2);
  dut d0 (.s(s), .o(o0));
  dut d1 (.s(s), .o(o1));
  dut d2 (.s(s), .o(o2));
endmodule
