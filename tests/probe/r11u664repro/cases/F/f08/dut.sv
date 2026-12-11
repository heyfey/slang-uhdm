module dut(input logic b, output logic y);
  function logic f;
    input signed b;
    f = b;
  endfunction
  always_comb y = f(b);
endmodule
