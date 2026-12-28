module top(input logic a, output logic y);
  generate
    function automatic logic f(logic b); return ~b; endfunction
  endgenerate
  assign y = f(a);
endmodule
