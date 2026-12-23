// § tpRelayCopyRefChainName577 (residue of pass 577: tools/probe/r11u577repro/README.md)
// Two relays: mid -> mid2 -> leaf; the leaf assigns whole.
module leaf #(parameter type addr_t = logic) (input addr_t a, output addr_t b);
  assign b = ~a;
endmodule
module mid2 #(parameter type addr_t = logic) (input addr_t a, output addr_t b);
  leaf #(.addr_t(addr_t)) u (.a(a), .b(b));
endmodule
module mid #(parameter int unsigned W = 0, type addr_t = logic [W-1:0])
  (input addr_t a_i, output addr_t b_o);
  mid2 #(.addr_t(addr_t)) u (.a(a_i), .b(b_o));
endmodule
module dut (input logic [31:0] a_i, output logic [31:0] b_o);
  mid #(.W(32)) u (.a_i(a_i), .b_o(b_o));
endmodule
