module dut(input logic a, output logic y);
  function automatic logic f(input logic x);
    logic matched;
    matched = 1'b0;
    matched = matched | x;
    return matched;
  endfunction
  assign y = f(a);
endmodule
