// The bound reads a package parameter.
package pk; parameter int unsigned AW = 12; endpackage
module leaf #(parameter type addr_t = logic) (input addr_t a, output logic y);
  always_comb y = ^a;
endmodule
module mid #(parameter type addr_t = logic [pk::AW-1:0])
  (input addr_t a_i, output logic y);
  leaf #(.addr_t(addr_t)) u (.a(a_i), .y(y));
endmodule
module dut (input logic [11:0] a_i, output logic y);
  mid u (.a_i(a_i), .y(y));
endmodule
