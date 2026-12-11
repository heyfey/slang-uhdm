function logic f(input signed b);
  return b;
endfunction
module dut(input logic a, output logic y);
  always_comb y = f(a);
endmodule
