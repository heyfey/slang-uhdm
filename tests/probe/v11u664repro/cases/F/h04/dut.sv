function logic f(input signed b);
  return b;
endfunction
module dut(input logic a, output logic y);
  assign y = f(a);
endmodule
