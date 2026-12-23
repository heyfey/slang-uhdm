package pk;
  function logic f(input signed b);
    return b;
  endfunction
endpackage
module dut import pk::*; (input logic a, output logic y);
  always_comb y = f(a) ^ pk::f(a);
endmodule
