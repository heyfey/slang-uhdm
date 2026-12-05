// The middle module itself writes a net of its type parameter whole; the
// leaf reads only.
module leaf #(parameter type addr_t = logic) (input addr_t a, output logic y);
  always_comb y = a[0];
endmodule
module mid #(parameter int unsigned W = 0, type addr_t = logic [W-1:0])
  (input addr_t a_i, output addr_t b_o, output logic y);
  assign b_o = a_i;
  leaf #(.addr_t(addr_t)) u (.a(a_i), .y(y));
endmodule
module dut (input logic [31:0] a_i, output logic [31:0] b_o, output logic y);
  mid #(.W(32)) u (.a_i(a_i), .b_o(b_o), .y(y));
endmodule
