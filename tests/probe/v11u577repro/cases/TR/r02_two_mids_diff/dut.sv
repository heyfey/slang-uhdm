// Two middle instances with different widths.
module leaf #(parameter type addr_t = logic) (input addr_t a, output logic y);
  always_comb y = ^a;
endmodule
module mid #(parameter int unsigned W = 0, type addr_t = logic [W-1:0])
  (input addr_t a_i, output logic y);
  leaf #(.addr_t(addr_t)) u (.a(a_i), .y(y));
endmodule
module dut (input logic [31:0] a_i, output logic y1, y2);
  mid #(.W(32)) u1 (.a_i(a_i), .y(y1));
  mid #(.W(8)) u2 (.a_i(a_i[7:0]), .y(y2));
endmodule
