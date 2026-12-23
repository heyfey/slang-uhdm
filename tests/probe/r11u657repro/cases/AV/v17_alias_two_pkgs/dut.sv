package pk;
  typedef struct packed { logic [7:0] a; logic b; } base_t;
endpackage
package pk2;
  typedef pk::base_t alias_t;
endpackage
module dut (input logic [8:0] d_i, output logic [8:0] q_o);
  pk2::alias_t v;
  assign v = d_i;
  assign q_o = v;
endmodule
