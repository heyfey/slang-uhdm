package pk;
  typedef struct packed { logic [7:0] a; logic b; } base_t;
endpackage
package pk2;
  typedef pk::base_t alias_t;
endpackage
module dut (input logic [$bits(pk2::alias_t)-1:0] d_i, output logic [$bits(pk2::alias_t)-1:0] q_o);
  assign q_o = d_i;
endmodule
