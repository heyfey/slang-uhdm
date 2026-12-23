function logic f;
  input signed b;
  f = b;
endfunction
module dut(input logic b, output logic y);
  assign y = f(b);
endmodule
