// The relayed type used in a variable, a cast and $bits in the leaf.
module leaf #(parameter type addr_t = logic) (input logic [63:0] a, output logic [31:0] y, output int n);
  addr_t v;
  always_comb begin
    v = addr_t'(a);
    y = 32'(v);
  end
  assign n = $bits(addr_t);
endmodule
module mid #(parameter int unsigned W = 0, type addr_t = logic [W-1:0])
  (input logic [63:0] a_i, output logic [31:0] y, output int n);
  leaf #(.addr_t(addr_t)) u (.a(a_i), .y(y), .n(n));
endmodule
module dut (input logic [63:0] a_i, output logic [31:0] y, output int n);
  mid #(.W(16)) u (.a_i(a_i), .y(y), .n(n));
endmodule
