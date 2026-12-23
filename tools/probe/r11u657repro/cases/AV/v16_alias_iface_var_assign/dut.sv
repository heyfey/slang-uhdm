package pk;
  typedef struct packed { logic [7:0] a; logic b; } base_t;
  typedef base_t alias_t;
endpackage
interface ifc (input logic [8:0] d);
  pk::alias_t v;
  assign v = d;
endinterface
module dut (input logic [8:0] d_i, output logic [8:0] q_o);
  ifc i (.d(d_i));
  assign q_o = i.v;
endmodule
