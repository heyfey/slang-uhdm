package p;
  function automatic logic f(input logic x, input logic z);
    logic acc = x | z;
    logic matched = 1'b0;
    matched = matched | acc;
    return matched;
  endfunction
endpackage
module dut import p::*; (input logic a, input logic b, output logic y);
  assign y = f(a, b);
endmodule
