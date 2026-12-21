package hp;
  typedef struct packed { logic a; logic b; logic [3:0] c; } e_t;
  parameter e_t EA = '{ a: 1'b0, b: 1'b1, c: 4'd3 };
endpackage
module rd import hp::*; (output logic o);
  assign o = 1'b0;
endmodule
module dut import hp::*; (output logic [1:0] o);
  rd u_rd (.o(o[1]));
  if (1) begin : g
    assign o[0] = EA.b;
  end
endmodule
