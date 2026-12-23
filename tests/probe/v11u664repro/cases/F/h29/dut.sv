module dut(input logic a, output logic y);
  function logic f(input signed b);
    return b;
  endfunction
  function logic g(input signed b);
    return f(b);
  endfunction
  assign y = g(a);
endmodule
