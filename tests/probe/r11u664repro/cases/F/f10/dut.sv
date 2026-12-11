module dut(input logic b, output logic y);
  function logic f;
    input signed b, c;
    f = b ^ c;
  endfunction
  always_comb y = f(b, 1'b0);
endmodule
