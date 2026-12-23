// § tpRelayCopyRefChainName577 (residue of pass v11u577: tools/probe/v11u577repro/README.md)
// The middle default is a local typedef that depends on W.
module leaf #(parameter type addr_t = logic) (input addr_t a, output logic y);
  always_comb y = ^a;
endmodule
module mid #(parameter int unsigned W = 0) (input logic [W-1:0] a_i, output logic y);
  typedef logic [W-1:0] w_t;
  localparam type addr_t = w_t;
  leaf #(.addr_t(addr_t)) u (.a(a_i), .y(y));
endmodule
module dut (input logic [31:0] a_i, output logic y);
  mid #(.W(32)) u (.a_i(a_i), .y(y));
endmodule
