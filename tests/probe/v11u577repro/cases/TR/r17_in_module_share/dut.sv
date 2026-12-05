// A type parameter defaulting to another of the same module, and relayed on.
module leaf #(parameter type addr_t = logic) (input addr_t a, output addr_t b);
  assign b = a;
endmodule
module mid #(parameter int unsigned W = 0, type t = logic [W-1:0], type addr_t = t)
  (input addr_t a_i, output addr_t b_o);
  leaf #(.addr_t(addr_t)) u (.a(a_i), .b(b_o));
endmodule
module dut (input logic [31:0] a_i, output logic [31:0] b_o);
  mid #(.W(32)) u (.a_i(a_i), .b_o(b_o));
endmodule
