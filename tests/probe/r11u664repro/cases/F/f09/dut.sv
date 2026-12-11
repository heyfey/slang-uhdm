module dut(input logic b, output logic y);
  function logic f;
    input signed [3:0] a;
    input signed b;
    f = b ^ a[0];
  endfunction
  always_comb y = f(4'd1, b);
endmodule
