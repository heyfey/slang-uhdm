package hp;
  typedef struct packed { logic a; logic b; logic [3:0] c; } e_t;
  parameter e_t EA = '{ a: 1'b0, b: 1'b1, c: 4'd3 };
endpackage
package ip;
  import hp::*;
  parameter logic LOC = 1'b1;
endpackage
module dut import hp::*; import ip::*; (output logic o);
  assign o = 1'b0;
endmodule
module top import hp::*; (output logic [1:0] o);
  dut u_dut (.o(o[0]));
  assign o[1] = EA.b;
endmodule
