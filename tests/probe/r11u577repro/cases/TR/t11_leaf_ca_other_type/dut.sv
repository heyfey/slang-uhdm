// The leaf's continuous assignment writes a signal of ANOTHER type whole; the
// signal of the type parameter is written by an always block.
module leaf #(parameter type addr_t = logic) (input addr_t a, output addr_t b, output logic [3:0] c);
  always_comb b = a;
  assign c = 4'(a);
endmodule
module mid #(parameter int unsigned W = 0, type addr_t = logic [W-1:0])
  (input addr_t a_i, output addr_t b_o, output logic [3:0] c);
  leaf #(.addr_t(addr_t)) u (.a(a_i), .b(b_o), .c(c));
endmodule
module dut (input logic [31:0] a_i, output logic [31:0] b_o, output logic [3:0] c);
  mid #(.W(32)) u (.a_i(a_i), .b_o(b_o), .c(c));
endmodule
