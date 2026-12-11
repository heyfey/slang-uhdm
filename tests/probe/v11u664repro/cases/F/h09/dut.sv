package pk;
  function logic f(input signed b);
    return b;
  endfunction
endpackage
module dut(input logic a, output logic y);
  assign y = pk::f(a);
endmodule
