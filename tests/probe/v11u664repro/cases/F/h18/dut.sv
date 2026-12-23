module dut(input logic a, output logic y);
  function logic f;
    input signed b;
    input unsigned c;
    f = b & c;
  endfunction
endmodule
