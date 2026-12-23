module dut(input logic [1:0] a, output logic [1:0] y);
  function automatic logic f(input logic x);
    logic matched = 1'b0;
    matched = matched | x;
    return matched;
  endfunction
  for (genvar c = 0; c < 2; c++) begin : g
    assign y[c] = f(a[c]);
  end
endmodule
