function logic f;
  input b;
  f = b;
endfunction
module dut(input logic b, output logic y);
  always_comb y = f(b);
endmodule
