module dut(input logic [1:0] a, input logic b, output logic [1:0] y);
  function automatic logic f(input logic x, input logic z);
    logic acc = x | z;
    logic matched = 1'b0;
    matched = matched | acc;
    return matched;
  endfunction
  for (genvar g = 0; g < 2; g++) begin : gl
    assign y[g] = f(a[g], b);
  end
endmodule
