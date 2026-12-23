module dut(input logic a, output logic [2:0] y);
  for (genvar g = 0; g < 3; g++) begin : gf
    function logic f(input signed b);
      return b;
    endfunction
    always_comb y[g] = f(a);
  end
endmodule
