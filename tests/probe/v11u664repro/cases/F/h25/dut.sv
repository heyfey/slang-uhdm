module child(input logic a, output logic y);
  function logic f(input signed b, c);
    return b ^ c;
  endfunction
  always_comb y = f(a, 'h1);
endmodule
module dut(input logic a, output logic [2:0] y);
  for (genvar g = 0; g < 3; g++) begin : gf
    child u(.a(a), .y(y[g]));
  end
endmodule
