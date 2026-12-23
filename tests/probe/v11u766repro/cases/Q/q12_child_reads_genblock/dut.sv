package hp;
  typedef struct packed { logic a; logic b; logic [3:0] c; } e_t;
  parameter e_t EA = '{ a: 1'b0, b: 1'b1, c: 4'd3 };
endpackage
package ip;
  import hp::*;
  parameter logic LOC = 1'b1;
endpackage
module rd import hp::*; (output logic o);
  if (1) begin : g
    assign o = EA.b;
  end
endmodule
module dut import hp::*; import ip::*; (output logic [1:0] o);
  rd u_rd (.o(o[1]));
  assign o[0] = 1'b0;
endmodule
