module dut(input logic a, output logic y);
  function logic f(input signed b = 1'b1);
    return b;
  endfunction
endmodule
