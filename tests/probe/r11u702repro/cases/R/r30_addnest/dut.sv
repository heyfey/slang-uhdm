module dut(input logic a, input logic b, output logic y);
  function automatic logic f(input logic x, input logic z);
    logic acc = x + (z | 1'b0);
    logic matched = 1'b0;
    matched = matched | acc;
    return matched;
  endfunction
  assign y = f(a, b);
endmodule
