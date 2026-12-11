function logic f(input unsigned b);
  return b;
endfunction
module dut(output logic y);
  assign y = f(1'b1);
endmodule
