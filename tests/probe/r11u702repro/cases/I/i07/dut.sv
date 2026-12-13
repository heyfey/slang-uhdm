module dut(input logic a, input logic b, output logic y);
  function automatic logic f(input logic x, input logic z);
    logic acc = 1'b1;
    logic matched = 1'b0;
    matched = matched | acc | x | z;
    return matched;
  endfunction
  assign y = f(a, b);
endmodule
