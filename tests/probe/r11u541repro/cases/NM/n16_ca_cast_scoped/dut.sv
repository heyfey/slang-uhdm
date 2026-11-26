// rank 15 face B control: a scoped package typedef cast in a cont_assign.
package pk;
  typedef logic [2:0] size_t;
endpackage
module dut (input logic [7:0] a, output logic [2:0] o);
  assign o = pk::size_t'(a);
endmodule
