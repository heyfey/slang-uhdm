// The relay of t01 into two leaf instances.
module leaf #(parameter type addr_t = logic) (input addr_t a, output addr_t b);
  assign b = ~a;
endmodule
module mid #(parameter int unsigned W = 0, type addr_t = logic [W-1:0])
  (input addr_t a_i, output addr_t b_o, output addr_t c_o);
  leaf #(.addr_t(addr_t)) u1 (.a(a_i), .b(b_o));
  leaf #(.addr_t(addr_t)) u2 (.a(a_i), .b(c_o));
endmodule
module dut (input logic [31:0] a_i, output logic [31:0] b_o, c_o);
  mid #(.W(32)) u (.a_i(a_i), .b_o(b_o), .c_o(c_o));
endmodule
