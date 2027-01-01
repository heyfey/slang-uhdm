`define IDX 0
module sub;
  logic s;
endmodule

module top;
  for (genvar i = 0; i < 2; i++) begin : g
    sub u ();
  end
  function logic f;
    f = g[`IDX + 1].u.s;
  endfunction
endmodule
