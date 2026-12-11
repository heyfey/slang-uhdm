module dut(input logic a, output logic y);
  function logic f(input signed [3:0] b);
    return b[0];
  endfunction
endmodule
