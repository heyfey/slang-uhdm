// v11u500 attack: two-level chain, only the middle overridden, $bits of each.
module leaf #(parameter type hd = logic [1:0], parameter type md = hd, parameter type tl = md) (output logic o);
  localparam int H = $bits(hd);
  localparam int M = $bits(md) + 1;
  localparam int T = 2 * $bits(tl);
  assign o = '0;
endmodule
module dut(output logic o1, o2);
  leaf #(.md(logic [3:0])) u1 (.o(o1));
  leaf #(.hd(logic [4:0]), .tl(logic [10:0])) u2 (.o(o2));
endmodule
