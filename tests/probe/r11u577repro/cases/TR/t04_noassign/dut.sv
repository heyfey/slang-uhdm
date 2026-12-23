// The relay of t01, the leaf has no assignment at all.
module leaf #(parameter type addr_t = logic) (input addr_t a, output logic y);
  always_comb y = a[0];
endmodule
module mid #(parameter int unsigned W = 0, type addr_t = logic [W-1:0])
  (input addr_t a_i, output logic y);
  leaf #(.addr_t(addr_t)) u (.a(a_i), .y(y));
endmodule
module dut (input logic [31:0] a_i, output logic y);
  mid #(.W(32)) u (.a_i(a_i), .y(y));
endmodule
