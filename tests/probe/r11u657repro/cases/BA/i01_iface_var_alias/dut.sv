package pk;
  typedef struct packed { logic [7:0] a; logic b; } base_t;
  typedef base_t alias_t;
endpackage
interface ifc;
  logic [$bits(pk::alias_t)-1:0] v;
endinterface
module dut (input logic [8:0] d_i, output logic [8:0] q_o);
  ifc i ();
  assign i.v = d_i;
  assign q_o = i.v;
endmodule
