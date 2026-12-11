function logic f(input signed b, c);
  return b & c;
endfunction
module dut(output logic y);
  assign y = f(1'b1, 1'b0);
endmodule
