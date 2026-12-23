module dut(input logic b, output logic [2:0] y);
  function logic f;
    input signed b;
    f = b;
  endfunction
  for (genvar i = 0; i < 3; i++) begin : g
    always_comb y[i] = f(b);
  end
endmodule
