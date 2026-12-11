function logic f;
  input signed b, c;
  f = b & c;
endfunction
module dut(input logic a, output logic y);
  assign y = f(a, a);
endmodule
