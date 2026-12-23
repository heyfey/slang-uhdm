interface ifc #(parameter int W = 4, parameter type d_t = logic [W-1:0]);
  typedef struct packed { d_t a; logic b; } s_t;
  s_t v;
  d_t q;
  assign q = v.a;
endinterface
module dut (input logic [4:0] x, output logic [4:0] y);
  ifc i();
  assign i.v = x;
  assign y = i.v;
endmodule
