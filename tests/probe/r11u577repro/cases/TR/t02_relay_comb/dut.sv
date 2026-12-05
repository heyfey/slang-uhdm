// The relay of t01, the leaf writes the net procedurally.
module leaf #(parameter type addr_t = logic) (input addr_t a, output addr_t b);
  always_comb b = ~a;
endmodule
module mid #(parameter int unsigned W = 0, type addr_t = logic [W-1:0])
  (input addr_t a_i, output addr_t b_o);
  leaf #(.addr_t(addr_t)) u (.a(a_i), .b(b_o));
endmodule
module dut (input logic [31:0] a_i, output logic [31:0] b_o);
  mid #(.W(32)) u (.a_i(a_i), .b_o(b_o));
endmodule
