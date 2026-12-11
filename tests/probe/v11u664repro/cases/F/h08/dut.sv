class C;
  function logic f(input signed b);
    return b;
  endfunction
endclass
module dut(output logic y);
  C c;
endmodule
