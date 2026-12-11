module dut(input logic a, output logic y);
  function logic f(input [1:0] a0, signed b);
    return b;
  endfunction
endmodule
