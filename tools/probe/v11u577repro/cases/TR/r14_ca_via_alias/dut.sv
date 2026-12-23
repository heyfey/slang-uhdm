// § tpRelayCopyRefChainName577 (residue of pass v11u577: tools/probe/v11u577repro/README.md)
// The leaf's CA writes a variable of an alias of the type.
module leaf #(parameter type addr_t = logic) (input addr_t a, output logic y);
  typedef addr_t al_t;
  al_t w;
  assign w = a;
  assign y = ^w;
endmodule
module mid #(parameter int unsigned W = 0, type addr_t = logic [W-1:0])
  (input addr_t a_i, output logic y);
  leaf #(.addr_t(addr_t)) u (.a(a_i), .y(y));
endmodule
module dut (input logic [31:0] a_i, output logic y);
  mid #(.W(32)) u (.a_i(a_i), .y(y));
endmodule
