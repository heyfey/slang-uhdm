// v11u500 attack: $bits of a signal over a type parameter inside a function body and an always block.
module leaf #(parameter type d_t = logic [6:0]) (input d_t r, output int o, output int p);
  function automatic int fw();
    return $bits(r);
  endfunction
  always_comb o = fw();
  always_comb p = $bits(r) + 1;
endmodule
module dut(input logic [6:0] i, input logic [1:0] j, output int o1, p1, o2, p2);
  leaf u1 (.r(i), .o(o1), .p(p1));
  leaf #(.d_t(logic [1:0])) u2 (.r(j), .o(o2), .p(p2));
endmodule
