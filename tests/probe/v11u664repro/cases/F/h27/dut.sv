interface ifc;
  function logic f(input signed b);
    return b;
  endfunction
endinterface
module dut(output logic y);
  ifc i();
endmodule
